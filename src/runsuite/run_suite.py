#!/usr/bin/env python3
"""One-command runner (`run-suite`) for the W3C OWL 2 Conformance test suite.

Supports:
  - `--reasoner hermit|openllet|jfact` via the OWL API runner jar (`smallscope.RunManifest`)
  - `--cmd '<template>'` for any external command-line reasoner with `{premise}` and
    `{conclusion}` placeholders (plus optional `{task}` and `{timeout}`, the seconds of --timeout).
  - `--ontologies ID,...` or `--limit-ontologies N` to run whole ontologies' tests only (a slice).

Default limits: 600 s per ontology/test (`--timeout`); no memory limit of the runner's own: Java's default heap
unless `--heap` is given, and no address-space cap for external CLI commands unless `--mem-mb` is given (via
`prlimit` on Linux). `--jobs N` runs N tests (or JVMs) at once. v1.0.0's defaults were 20 s, `--heap 1536m` and
`--mem-mb 2048`.
"""

from __future__ import annotations

import argparse
import collections
import concurrent.futures
import os
import pathlib
import re
import shlex
import shutil
import subprocess
import sys
import tempfile
import time
from dataclasses import dataclass

W3C_INCONSISTENT_ONTOLOGY = (
    "Prefix(owl:=<http://www.w3.org/2002/07/owl#>)"
    "Ontology(<http://example.com/inconsistentOntology> "
    "SubClassOf(owl:Thing owl:Nothing))"
)

QUESTION_ORDER = [
    "consistent",
    "A_sat",
    "B_sat",
    "A_sub_B",
    "B_sub_A",
    "Top_sub_A",
    "Top_sub_B",
    "a_in_A",
    "a_in_B",
    "b_in_A",
    "b_in_B",
]
QUESTION_RANK = {q: i for i, q in enumerate(QUESTION_ORDER)}
INVERT_ENTAILMENT = {"A_sat", "B_sat"}

EXPECTED_BY_TYPE = {
    "ConsistencyTest": "consistent",
    "InconsistencyTest": "inconsistent",
    "PositiveEntailmentTest": "entailed",
    "NegativeEntailmentTest": "not_entailed",
    "Observation": "-",
}

RESULT_HEADER = [
    "test_id",
    "tier",
    "ontology_id",
    "class_label",
    "question",
    "test_type",
    "expected",
    "reasoner_answer",
    "verdict",
    "evidence_status",
    "evidence_path",
    "ms",
    "detail",
]

CLASS_ASSERT_RE = re.compile(
    r"^\s*ClassAssertion\((test|suite):(\w+)\s+:([^\s)]+)\)\s*$"
)
DATA_ASSERT_RE = re.compile(
    r'^\s*DataPropertyAssertion\((test|suite):(\w+)\s+:([^\s]+)\s+"((?:\\.|[^"\\])*)"\^\^xsd:string\)\s*$'
)
# The test individual a manifest line is about (one axiom per line, as every manifest of the suite is written).
SUBJECT_RE = re.compile(
    r"^\s*(?:Declaration\(NamedIndividual\(|ClassAssertion\((?:test|suite):\w+\s+"
    r"|(?:Data|Object)PropertyAssertion\((?:test|suite):\w+\s+):([^\s)]+)"
)
ONTOLOGY_ID_RE = re.compile(r'^\s*DataPropertyAssertion\(suite:ontologyId\s+:([^\s]+)\s+"([^"]*)"')


@dataclass
class ManifestTest:
    test_id: str
    test_type: str
    tier: str
    ontology_id: str
    class_label: str
    question: str
    premise_ofn: str
    conclusion_ofn: str | None
    evidence_status: str
    evidence_path: str

    @property
    def scored(self) -> bool:
        return self.test_type != "Observation"

    @property
    def is_consistency(self) -> bool:
        return (
            self.test_type in ("ConsistencyTest", "InconsistencyTest")
            or (self.test_type == "Observation" and self.conclusion_ofn is None)
        )

    @property
    def expected(self) -> str:
        return EXPECTED_BY_TYPE.get(self.test_type, "-")


def fs_unescape(raw: str) -> str:
    out: list[str] = []
    i = 0
    n = len(raw)
    while i < n:
        ch = raw[i]
        if ch == "\\" and i + 1 < n:
            nxt = raw[i + 1]
            if nxt == "n":
                out.append("\n")
            elif nxt == '"':
                out.append('"')
            elif nxt == "\\":
                out.append("\\")
            else:
                out.append(nxt)
            i += 2
        else:
            out.append(ch)
            i += 1
    return "".join(out)


def parse_manifest_python(manifest_path: pathlib.Path) -> list[ManifestTest]:
    """Parse an exported Functional-Style Syntax manifest for `--cmd` mode."""
    types: dict[str, str] = {}
    props: dict[str, dict[str, str]] = collections.defaultdict(dict)

    with manifest_path.open("r", encoding="utf-8") as f:
        for line in f:
            m = CLASS_ASSERT_RE.match(line)
            if m:
                ns, cls, ind = m.groups()
                if (ns == "test" and cls in (
                    "ConsistencyTest", "InconsistencyTest",
                    "PositiveEntailmentTest", "NegativeEntailmentTest"
                )) or (ns == "suite" and cls == "Observation"):
                    types[ind] = cls
                continue
            m = DATA_ASSERT_RE.match(line)
            if m:
                ns, prop, ind, val = m.groups()
                props[ind][f"{ns}:{prop}"] = fs_unescape(val)

    tests: list[ManifestTest] = []
    for ind, ttype in types.items():
        p = props.get(ind, {})
        conc = None
        if ttype == "PositiveEntailmentTest":
            conc = p.get("test:fsConclusionOntology")
        elif ttype == "NegativeEntailmentTest":
            conc = p.get("test:fsNonConclusionOntology")
        elif ttype == "Observation":
            conc = p.get("suite:fsQueryOntology")
        tests.append(
            ManifestTest(
                test_id=p.get("test:identifier", ind),
                test_type=ttype,
                tier=p.get("suite:tier", ""),
                ontology_id=p.get("suite:ontologyId", ""),
                class_label=p.get("suite:classLabel", ""),
                question=p.get("suite:question", ""),
                premise_ofn=p.get("test:fsPremiseOntology", ""),
                conclusion_ofn=conc,
                evidence_status=p.get("suite:evidenceStatus", ""),
                evidence_path=p.get("suite:evidencePath", "-"),
            )
        )
    tests.sort(key=lambda t: (t.tier, t.ontology_id, QUESTION_RANK.get(t.question, 999), t.test_id))
    return tests


def resolve_manifests(manifest_arg: pathlib.Path, include_observations: bool) -> list[pathlib.Path]:
    if manifest_arg.is_dir():
        gold_ce = manifest_arg / "manifests" / "gold-counterexample.ofn"
        gold_cov = manifest_arg / "manifests" / "gold-coverage.ofn"
        gold = manifest_arg / "manifests" / "gold.ofn"
        obs = manifest_arg / "manifests" / "observations.ofn"
        if gold_ce.exists() and gold_cov.exists():
            out = [gold_ce, gold_cov]
        elif gold.exists():
            out = [gold]
        else:
            sys.exit(
                f"export directory {manifest_arg} does not contain manifests/gold-counterexample.ofn "
                f"and manifests/gold-coverage.ofn (or manifests/gold.ofn)"
            )
        if include_observations and obs.exists():
            out.append(obs)
        return out
    if not manifest_arg.exists():
        sys.exit(f"manifest not found: {manifest_arg}")
    return [manifest_arg]


def slice_manifests(
    manifests: list[pathlib.Path], out_dir: pathlib.Path, ids: list[str] | None, limit: int | None
) -> list[pathlib.Path]:
    """Write each manifest again with only the tests of the chosen ontologies, all of each ontology's tests:
    those named in `ids`, or the first `limit` ontologies in the order they appear (across the manifests)."""
    out_dir.mkdir(parents=True, exist_ok=True)
    found: set[str] = set()
    left = limit
    out: list[pathlib.Path] = []
    for m in manifests:
        ont_of: dict[str, str] = {}
        order: list[str] = []
        with m.open("r", encoding="utf-8") as f:
            for line in f:
                hit = ONTOLOGY_ID_RE.match(line)
                if hit:
                    ont_of[hit.group(1)] = hit.group(2)
                    if hit.group(2) not in order:
                        order.append(hit.group(2))
        if ids is not None:
            keep = set(ids) & set(order)
        else:
            keep = set(order[:left])
            left -= len(keep)
        found |= keep
        if not keep:
            continue
        sliced = out_dir / f"{m.stem}.slice.ofn"
        with m.open("r", encoding="utf-8") as f, sliced.open("w", encoding="utf-8", newline="\n") as g:
            for line in f:
                subj = SUBJECT_RE.match(line)
                if subj and subj.group(1) in ont_of and ont_of[subj.group(1)] not in keep:
                    continue
                g.write(line)
        out.append(sliced)
    if ids is not None and set(ids) - found:
        sys.exit(f"--ontologies: not in the manifest(s): {', '.join(sorted(set(ids) - found))}")
    if not out:
        sys.exit("the slice selects no test")
    return out


def owlapi_java_argv(
    heap: str | None,
    jar_path: pathlib.Path,
    jvm_opts: list[str],
    manifest_path: pathlib.Path,
    part_file: pathlib.Path,
    reasoner: str,
    timeout: int,
    j: int,
    jobs: int,
) -> list[str]:
    """The java command of one RunManifest worker; -Xmx only when a heap is given (else Java's own default)."""
    return [
        "java",
        *([f"-Xmx{heap}"] if heap else []),
        *jvm_opts,
        "-cp",
        str(jar_path),
        "smallscope.RunManifest",
        str(manifest_path),
        str(part_file),
        reasoner,
        str(timeout),
        str(j),
        str(jobs),
    ]


def run_owlapi_manifest(
    manifest_path: pathlib.Path,
    jar_path: pathlib.Path,
    reasoner: str,
    timeout: int,
    heap: str | None,
    jobs: int,
    work_dir: pathlib.Path,
    jvm_opts: list[str] | None = None,
) -> list[list[str]]:
    """Run smallscope.RunManifest across `jobs` JVMs with automatic restart on timeout (exit 3)."""
    if not jar_path.exists():
        sys.exit(f"runner jar not found: {jar_path} (build with `cd src/runner && mvn -q package`)")

    part_files = [work_dir / f"{manifest_path.stem}-part-{j}.tsv" for j in range(jobs)]
    for pf in part_files:
        pf.unlink(missing_ok=True)

    procs: dict[int, subprocess.Popen[bytes]] = {}
    restarts = collections.Counter()
    max_restarts = 200
    while True:
        for j in range(jobs):
            if j in procs and procs[j].poll() is None:
                continue
            if j in procs:
                rc = procs[j].returncode
                if rc == 0:
                    continue
                if rc != 3:
                    sys.exit(f"smallscope.RunManifest shard {j} failed with exit code {rc}")
                restarts[j] += 1
                if restarts[j] > max_restarts:
                    sys.exit(f"smallscope.RunManifest shard {j} exceeded {max_restarts} timeout restarts")
            cmd = owlapi_java_argv(heap, jar_path, jvm_opts or [], manifest_path, part_files[j], reasoner, timeout, j, jobs)
            procs[j] = subprocess.Popen(cmd)
        if all(p.poll() is not None and p.returncode == 0 for p in procs.values()):
            break
        for p in procs.values():
            try:
                p.wait(timeout=2)
            except subprocess.TimeoutExpired:
                pass

    rows: list[list[str]] = []
    for pf in part_files:
        if pf.exists():
            for line in pf.read_text(encoding="utf-8").splitlines():
                if line.strip():
                    rows.append(line.split("\t"))
            pf.unlink(missing_ok=True)

    rows.sort(key=lambda r: (r[1], r[2], QUESTION_RANK.get(r[4], 999), r[0]))
    return rows


def parse_cmd_output(stdout: str, is_consistency: bool) -> tuple[str, str]:
    """Map the last non-empty stdout line of a `--cmd` invocation to (answer, kind)."""
    lines = [ln.strip() for ln in stdout.splitlines() if ln.strip()]
    if not lines:
        return "error", "empty stdout"
    tok = lines[-1].split()[0].lower()
    if tok in ("unknown", "unsupported"):
        return "unsupported", lines[-1][:200]
    if tok == "error":
        return "error", lines[-1][:200]
    if is_consistency:
        if tok in ("consistent", "false", "not_entailed", "no"):
            return "consistent", ""
        if tok in ("inconsistent", "true", "entailed", "yes"):
            return "inconsistent", ""
    else:
        if tok in ("true", "entailed", "yes"):
            return "entailed", ""
        if tok in ("false", "not_entailed", "no"):
            return "not_entailed", ""
        if tok == "inconsistent":
            return "inconsistent", ""
    return "error", f"unrecognized output: {lines[-1][:160]}"


def run_single_cmd_test(
    test: ManifestTest,
    template: str,
    timeout: int,
    mem_mb: int,
    use_prlimit: bool,
) -> list[str]:
    task = "consistency" if test.is_consistency else "entailment"
    conc_doc = W3C_INCONSISTENT_ONTOLOGY if test.is_consistency else (test.conclusion_ofn or "")
    t0 = time.monotonic()
    with tempfile.TemporaryDirectory(prefix="runsuite-") as tmp:
        tmp_dir = pathlib.Path(tmp)
        premise_file = tmp_dir / "premise.ofn"
        conclusion_file = tmp_dir / "conclusion.ofn"
        premise_file.write_text(test.premise_ofn + "\n", encoding="utf-8")
        conclusion_file.write_text(conc_doc + "\n", encoding="utf-8")

        tokens = shlex.split(template)
        argv = [
            tok.replace("{premise}", str(premise_file))
            .replace("{conclusion}", str(conclusion_file))
            .replace("{task}", task)
            .replace("{timeout}", str(timeout))
            for tok in tokens
        ]
        if use_prlimit and mem_mb > 0:
            argv = ["prlimit", f"--as={mem_mb * 1024 * 1024}", "--"] + argv

        detail = ""
        try:
            proc = subprocess.run(
                argv,
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True,
                timeout=timeout,
            )
            ms = int((time.monotonic() - t0) * 1000)
            ans, parse_detail = parse_cmd_output(proc.stdout, test.is_consistency)
            stderr_lines = [ln.strip() for ln in proc.stderr.splitlines() if ln.strip()]
            first_stderr = stderr_lines[0][:200] if stderr_lines else ""
            if proc.returncode != 0:
                if ans == "unsupported" and proc.returncode > 0:
                    detail = f"exit {proc.returncode}" + (f": {parse_detail}" if parse_detail else "")
                else:
                    raw_note = first_stderr or parse_detail or f"stdout={ans}"
                    ans = "error"
                    detail = f"exit {proc.returncode}: {raw_note}"
            else:
                if parse_detail:
                    detail = parse_detail
                elif first_stderr:
                    detail = first_stderr
                else:
                    detail = ""
        except subprocess.TimeoutExpired:
            ms = int((time.monotonic() - t0) * 1000)
            ans = "timeout"
            detail = f"after {timeout} s"
        except Exception as exc:
            ms = int((time.monotonic() - t0) * 1000)
            ans = "error"
            detail = f"{type(exc).__name__}: {exc}"[:200]

    if ans in ("unsupported", "error", "timeout"):
        verdict = ans
    elif not test.scored:
        verdict = "observation"
    else:
        verdict = "pass" if ans == test.expected else "fail"

    return [
        test.test_id,
        test.tier,
        test.ontology_id,
        test.class_label,
        test.question,
        test.test_type,
        test.expected,
        ans,
        verdict,
        test.evidence_status,
        test.evidence_path,
        str(ms),
        detail.replace("\t", " ").replace("\n", " "),
    ]


def run_cmd_manifest(
    manifest_path: pathlib.Path,
    template: str,
    timeout: int,
    mem_mb: int,
    jobs: int,
) -> list[list[str]]:
    tests = parse_manifest_python(manifest_path)
    total = len(tests)
    use_prlimit = os.name == "posix" and shutil.which("prlimit") is not None
    rows: list[list[str]] = []
    t_start = time.monotonic()
    if jobs <= 1 or total <= 1:
        for idx, t in enumerate(tests, start=1):
            rows.append(run_single_cmd_test(t, template, timeout, mem_mb, use_prlimit))
            if idx % 1000 == 0:
                elapsed = time.monotonic() - t_start
                print(f"[run-suite] progress: {idx}/{total} tests ({elapsed:.1f}s)", file=sys.stderr, flush=True)
        return rows
    done = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as ex:
        futures = [ex.submit(run_single_cmd_test, t, template, timeout, mem_mb, use_prlimit) for t in tests]
        for fut in concurrent.futures.as_completed(futures):
            rows.append(fut.result())
            done += 1
            if done % 1000 == 0:
                elapsed = time.monotonic() - t_start
                print(f"[run-suite] progress: {done}/{total} tests ({elapsed:.1f}s)", file=sys.stderr, flush=True)
    rows.sort(key=lambda r: (r[1], r[2], QUESTION_RANK.get(r[4], 999), r[0]))
    return rows


def write_reports(rows: list[list[str]], out_dir: pathlib.Path, runner_label: str) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)
    with (out_dir / "results.tsv").open("w", encoding="utf-8", newline="\n") as f:
        f.write("\t".join(RESULT_HEADER) + "\n")
        for r in rows:
            f.write("\t".join(r) + "\n")

    failures = [r for r in rows if r[8] == "fail"]
    with (out_dir / "failures.tsv").open("w", encoding="utf-8", newline="\n") as f:
        f.write("test_id\ttier\tontology_id\tclass_label\tquestion\texpected\treasoner_answer\tevidence_path\n")
        for r in failures:
            f.write("\t".join([r[0], r[1], r[2], r[3], r[4], r[6], r[7], r[10]]) + "\n")

    overall: dict[str, int] = collections.Counter()
    by_tier: dict[str, dict[str, int]] = collections.defaultdict(collections.Counter)
    by_class: dict[str, dict[str, int]] = collections.defaultdict(collections.Counter)

    for r in rows:
        tier, cls_str, verdict = r[1], r[3], r[8]
        overall[verdict] += 1
        by_tier[tier][verdict] += 1
        for lbl in (cls_str.split(",") if cls_str else ["-"]):
            by_class[lbl][verdict] += 1

    verdicts = ["pass", "fail", "unsupported", "error", "timeout", "observation"]
    scored = collections.Counter(r[8] for r in rows if r[5] != "Observation")
    compared = scored["pass"] + scored["fail"]
    md: list[str] = [
        f"# Suite Run Summary ({runner_label})",
        "",
        f"Total entries executed: **{len(rows)}** "
        f"(scored: {sum(scored.values())}, unscored observations: {len(rows) - sum(scored.values())}).",
        "",
        f"Answers compared with the expected answer: **{compared}** (pass {scored['pass']}, fail {scored['fail']}); "
        f"scored tests without an answer: unsupported {scored['unsupported']}, error {scored['error']}, "
        f"timeout {scored['timeout']}.",
        "",
        "## Overall",
        "",
        "| Verdict | Count |",
        "|---|---:|",
    ]
    for v in verdicts:
        if overall[v] or v in ("pass", "fail", "unsupported", "error", "timeout"):
            md.append(f"| {v} | {overall[v]} |")

    md.extend([
        "",
        "## Totals per Tier",
        "",
        "| Tier | Pass | Fail | Unsupported | Error | Timeout | Observation |",
        "|---|---:|---:|---:|---:|---:|---:|",
    ])
    for tier in sorted(by_tier):
        c = by_tier[tier]
        md.append(
            f"| {tier} | {c['pass']} | {c['fail']} | {c['unsupported']} | "
            f"{c['error']} | {c['timeout']} | {c['observation']} |"
        )

    md.extend([
        "",
        "## Totals per Class Label",
        "",
        "*(Witnesses belonging to two classes, such as `H1,O1` or `H2,O2`, are counted under each label.)*",
        "",
        "| Class | Pass | Fail | Unsupported | Error | Timeout | Observation |",
        "|---|---:|---:|---:|---:|---:|---:|",
    ])
    for lbl in sorted(by_class):
        c = by_class[lbl]
        md.append(
            f"| {lbl} | {c['pass']} | {c['fail']} | {c['unsupported']} | "
            f"{c['error']} | {c['timeout']} | {c['observation']} |"
        )

    md.extend([
        "",
        f"## Failures ({len(failures)})",
        "",
        "*`failures.tsv` lists the answers that differ from the expected answer (verdict `fail`); tests that ended "
        "`unsupported`, `error` or `timeout` are in `results.tsv`. This table shows at most 50.*",
        "",
    ])
    if not failures:
        md.append(
            "No answer differs from the expected answer."
            if compared
            else "No answer was compared: every scored test ended unsupported, error or timeout."
        )
    else:
        md.extend([
            "| Ontology | Class | Question | Expected | Got | Evidence |",
            "|---|---|---|---|---|---|",
        ])
        for r in failures[:50]:
            md.append(f"| {r[2]} | {r[3]} | {r[4]} | {r[6]} | {r[7]} | {r[10]} |")
        if len(failures) > 50:
            md.append(f"\n*(Showing first 50 of {len(failures)}; see `failures.tsv` for all failures.)*")

    summary_text = "\n".join(md) + "\n"
    (out_dir / "summary.md").write_text(summary_text, encoding="utf-8", newline="\n")
    print(summary_text)


def check_reproduction(
    rows: list[list[str]],
    witnesses_path: pathlib.Path,
    reasoner_key: str,
    out_dir: pathlib.Path,
) -> tuple[int, int, int]:
    """Reconstruct 11-question codes from results and compare with witnesses.tsv."""
    expected_codes: dict[str, tuple[str, str]] = {}
    with witnesses_path.open("r", encoding="utf-8") as f:
        f.readline()  # header
        for idx, raw in enumerate(f, start=1):
            line = raw.rstrip("\r\n")
            if not line:
                continue
            cls_label, ans_str, _ = line.split("\t")
            parsed = {}
            for tok in ans_str.split():
                if "=" in tok:
                    k, v = tok.split("=", 1)
                    parsed[k] = v
            if reasoner_key in parsed:
                expected_codes[f"w{idx:04d}"] = (cls_label, parsed[reasoner_key])

    by_ont: dict[str, dict[str, str]] = collections.defaultdict(dict)
    for r in rows:
        if r[1] == "counterexample":
            by_ont[r[2]][r[4]] = r[7]  # question -> reasoner_answer

    def reconstruct(qmap: dict[str, str]) -> str:
        cons = qmap.get("consistent")
        if cons == "inconsistent":
            return "i"
        if cons != "consistent":
            return f"no-answer:{cons}"
        bits: list[str] = []
        for q in QUESTION_ORDER[1:]:
            ans = qmap.get(q)
            if ans not in ("entailed", "not_entailed"):
                return f"incomplete:{q}={ans}"
            if q in INVERT_ENTAILMENT:
                bits.append("0" if ans == "entailed" else "1")
            else:
                bits.append("1" if ans == "entailed" else "0")
        return "c" + "".join(bits)

    matched = 0
    mismatched = 0
    rep_lines = ["ontology_id\tclass_label\tarchive_code\treproduced_code\tstatus"]
    mismatches: list[tuple[str, str, str, str]] = []
    for ont_id, (cls_label, arch_code) in sorted(expected_codes.items()):
        got_code = reconstruct(by_ont.get(ont_id, {}))
        if got_code == arch_code:
            matched += 1
            rep_lines.append(f"{ont_id}\t{cls_label}\t{arch_code}\t{got_code}\tmatch")
        else:
            mismatched += 1
            rep_lines.append(f"{ont_id}\t{cls_label}\t{arch_code}\t{got_code}\tmismatch")
            mismatches.append((ont_id, cls_label, arch_code, got_code))

    # Also record witnesses without an archive code for this reasoner (e.g., 7 Openllet failures).
    absent = 0
    for ont_id in sorted(by_ont):
        if ont_id not in expected_codes:
            absent += 1
            got_code = reconstruct(by_ont[ont_id])
            rep_lines.append(f"{ont_id}\t-\t(absent)\t{got_code}\tarchive-absent")

    (out_dir / "reproduction.tsv").write_text("\n".join(rep_lines) + "\n", encoding="utf-8", newline="\n")

    md = [
        f"# Counterexample Tier Reproduction ({reasoner_key})",
        "",
        f"- Archive cases with `{reasoner_key}=` code: **{len(expected_codes)}**",
        f"- Exact matches: **{matched} / {len(expected_codes)}**",
        f"- Mismatches: **{mismatched}**",
        f"- Cases without `{reasoner_key}=` in archive (undecided in original campaign): **{absent}**",
    ]
    if mismatches:
        md.extend(["", "## Mismatches", "", "| Ontology | Class | Archive | Reproduced |", "|---|---|---|---|"])
        for ont_id, cls_label, arch_code, got_code in mismatches[:50]:
            md.append(f"| {ont_id} | {cls_label} | `{arch_code}` | `{got_code}` |")
    (out_dir / "reproduction.md").write_text("\n".join(md) + "\n", encoding="utf-8", newline="\n")
    print(f"Reproduction ({reasoner_key}): {matched}/{len(expected_codes)} matched, {mismatched} mismatched ({absent} absent in archive)")
    return matched, len(expected_codes), mismatched


def build_parser(repo_root: pathlib.Path) -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(description="Run an OWL 2 DL reasoner on the W3C conformance test suite.")
    p.add_argument(
        "--manifest",
        type=pathlib.Path,
        required=True,
        help="Path to a .ofn manifest file or the suite root directory containing manifests/gold-counterexample.ofn and manifests/gold-coverage.ofn.",
    )
    p.add_argument(
        "--observations",
        action="store_true",
        help="When --manifest is the suite root directory, also run manifests/observations.ofn (unscored).",
    )
    mode = p.add_mutually_exclusive_group(required=True)
    mode.add_argument(
        "--reasoner",
        choices=("hermit", "openllet", "jfact"),
        help="Run an OWL API reasoner inside the runner jar.",
    )
    mode.add_argument(
        "--cmd",
        type=str,
        help="External command template with {premise} and {conclusion} (and optional {task}).",
    )
    p.add_argument("--out", type=pathlib.Path, required=True, help="Output directory for results.")
    p.add_argument("--timeout", type=int, default=600, help="Per-ontology / per-test timeout in seconds (default: 600).")
    p.add_argument(
        "--heap",
        type=str,
        default=None,
        help="JVM heap cap (-Xmx) for --reasoner, e.g. 8g (default: none, Java's own default heap).",
    )
    p.add_argument(
        "--mem-mb",
        type=int,
        default=0,
        help="Virtual memory cap in MB via prlimit on Linux for --cmd (default: 0, no cap).",
    )
    p.add_argument(
        "--jobs",
        type=int,
        default=4,
        help="Tests (or JVMs in --reasoner mode) run at once, each in its own process (default: 4). For heavy tests "
        "use fewer, or give each JVM about the machine's memory divided by N with --heap.",
    )
    p.add_argument(
        "--jar",
        type=pathlib.Path,
        default=repo_root / "src" / "runner" / "target" / "dl-runner.jar",
        help="Path to dl-runner.jar for --reasoner mode.",
    )
    p.add_argument(
        "--jvm-opt",
        action="append",
        default=[],
        help="Extra JVM option passed to java in --reasoner mode (repeatable).",
    )
    p.add_argument(
        "--fail-on-fail",
        "--ci",
        dest="fail_on_fail",
        action="store_true",
        help="Exit with status 1 if any scored test fails, errors, or times out (for CI).",
    )
    p.add_argument(
        "--require-answers",
        action="store_true",
        help="Exit with status 1 if no scored test got an answer that could be compared (all unsupported, error or timeout).",
    )
    slice_opt = p.add_mutually_exclusive_group()
    slice_opt.add_argument(
        "--ontologies",
        type=str,
        default=None,
        help="Run only the tests of these ontologies (comma-separated ontology ids, e.g. w0048,c0001).",
    )
    slice_opt.add_argument(
        "--limit-ontologies",
        type=int,
        default=None,
        help="Run only the tests of the first N ontologies, in manifest order.",
    )
    p.add_argument(
        "--reproduce",
        type=pathlib.Path,
        default=None,
        help=argparse.SUPPRESS,
    )
    p.add_argument(
        "--reproduce-key",
        type=str,
        default=None,
        help=argparse.SUPPRESS,
    )
    return p


def main() -> None:
    args = build_parser(pathlib.Path(__file__).resolve().parents[2]).parse_args()

    manifests = resolve_manifests(args.manifest, args.observations)
    args.out.mkdir(parents=True, exist_ok=True)
    if args.ontologies is not None or args.limit_ontologies is not None:
        ids = [x.strip() for x in args.ontologies.split(",") if x.strip()] if args.ontologies is not None else None
        manifests = slice_manifests(manifests, args.out, ids, args.limit_ontologies)
    all_rows: list[list[str]] = []

    if args.reasoner:
        label = args.reasoner
        for m in manifests:
            all_rows.extend(
                run_owlapi_manifest(
                    m, args.jar, args.reasoner, args.timeout, args.heap, args.jobs, args.out, args.jvm_opt
                )
            )
    else:
        label = "cmd"
        for m in manifests:
            all_rows.extend(run_cmd_manifest(m, args.cmd, args.timeout, args.mem_mb, args.jobs))

    write_reports(all_rows, args.out, label)

    if args.reproduce:
        key = args.reproduce_key or args.reasoner
        if not key:
            sys.exit("--reproduce-key is required with --reproduce when using --cmd")
        _, _, mismatched = check_reproduction(all_rows, args.reproduce, key, args.out)
        if mismatched > 0:
            sys.exit(1)

    if args.fail_on_fail:
        bad = sum(
            1
            for r in all_rows
            if not r[5].startswith("Observation") and r[6] != "-" and r[8] in ("fail", "error", "timeout")
        )
        if bad > 0:
            sys.exit(1)

    if args.require_answers:
        compared = sum(1 for r in all_rows if r[5] != "Observation" and r[8] in ("pass", "fail"))
        if compared == 0:
            print("--require-answers: no scored test got an answer that could be compared", file=sys.stderr)
            sys.exit(1)


if __name__ == "__main__":
    main()
