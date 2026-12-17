#!/usr/bin/env python3
"""Rescore Konclude 0.7.0's runs under the adapter's general rule (the paper's row in its table of outcomes per test; section "Reasoners on the Quick Core", paragraph "Konclude").

The rule: a Konclude call that printed an {error} line is an Error, also when the same output reports the premise
inconsistent. The adapter as run (adapters/as-run/konclude_adapter.py and its raw-output twin) exempted one kind of
{error} line, "'<step>' processing step failed.", whenever the output also said "... is inconsistent."; such a call
answered true (entailed) or, for the consistency question, inconsistent. The files as run
(per-test-results/konclude-0.7.0/{,repeat/,raw-run/}results.tsv.gz) show that reading; this script writes the rescored
results beside them (results-rescored.tsv.gz).

Which calls fall under the rule, from the adapter log alone (no new run): the adapter checks, in this order, signal
(error), unsupported pattern (unsupported), {error} lines other than the exempted ones (error), non-zero exit (error),
then the answer. So a logged call whose outcome is an answer (true, false, consistent, inconsistent) and whose
error_lines count is above zero printed only exempted lines: exactly the calls the exemption decided. Under the rule
each becomes verdict "error", answer "error"; the runner's other columns are kept.

Usage: python3 -I tools/rescore_konclude.py [OUT_DIR]        (from the repository root)
Without OUT_DIR it writes per-test-results/konclude-0.7.0/{,repeat/,raw-run/}results-rescored.tsv.gz; with OUT_DIR it
writes OUT_DIR/{table,repeat,raw-run}/results-rescored.tsv.gz instead (to compare with the released files). It also
writes affected-0.7.0.tsv (the calls under the rule in the table's run) there, and prints the counts below. gzip with
mtime 0 and no file name: the decompressed rows are the same on any machine; the compressed bytes are the same only
with the same zlib, so compare the released files after decompressing them.
"""
import collections
import gzip
import hashlib
import io
import pathlib
import sys

P = pathlib.Path("per-test-results")
RUNS = {  # name: folder holding results.tsv.gz and adapter-log.tsv.gz
    "0.7.0 table": P / "konclude-0.7.0",
    "0.7.0 repeat": P / "konclude-0.7.0/repeat",
    "0.7.0 raw-run": P / "konclude-0.7.0/raw-run",
    "189a00b1 table": P / "konclude-189a00b1",
    "189a00b1 repeat": P / "konclude-189a00b1/repeat",
    "189a00b1 raw-run": P / "konclude-189a00b1/raw-run",
}
OUT_NAME = {"0.7.0 table": "table", "0.7.0 repeat": "repeat", "0.7.0 raw-run": "raw-run"}
MANIFEST_SHA = {"gold-counterexample.ofn": "55f27f38", "gold-coverage.ofn": "fd450a55"}
TIERS = ("counterexample", "coverage")
COLS = ("pass", "fail", "unsupported", "timeout", "error")
NAMES = {"pass": "Match", "fail": "Differ", "unsupported": "Unsupp.", "timeout": "Time-out", "error": "Error"}
ANSWERS = {"true", "false", "consistent", "inconsistent"}


def say(s=""):
    print(s)


def premises():
    sys.path.insert(0, "src/runsuite")
    import run_suite
    out = {}
    for name, sha in MANIFEST_SHA.items():
        p = pathlib.Path("manifests") / name
        got = hashlib.sha256(p.read_bytes()).hexdigest()
        if not got.startswith(sha):
            sys.exit(f"{name}: sha256 {got[:8]}, expected {sha}")
        for t in run_suite.parse_manifest_python(p):
            out[t.test_id] = t.premise_ofn
    return out


def load(name):
    d = RUNS[name]
    rows = [ln.rstrip("\n").split("\t") for ln in gzip.open(d / "results.tsv.gz", "rt", encoding="utf-8")]
    head, rows = rows[0], rows[1:]
    log = {}
    dup = 0
    for ln in gzip.open(d / "adapter-log.tsv.gz", "rt", encoding="utf-8"):
        p = ln.rstrip("\n").split("\t")
        if p[0] == "test_id":
            continue
        dup += p[0] in log
        log[p[0]] = p
    return head, rows, log, dup


def affected(log):
    """Test ids whose call answered only thanks to the exemption."""
    return {t for t, p in log.items() if p[2] in ANSWERS and int(p[4]) > 0}


def rescore(rows, hit):
    out = []
    for r in rows:
        if r[0] in hit:
            r = r[:]
            r[7], r[8] = "error", "error"
            r[12] = "exit 1: Konclude error line: processing step failed (rescored under the general rule)"
        out.append(r)
    return out


def row_of(rows):
    c = {t: collections.Counter() for t in TIERS}
    for r in rows:
        c[r[1]][r[8]] += 1
    return c


def cells(c):
    return " | ".join(f"{c['counterexample'][v]:,}/{c['coverage'][v]:,}" for v in COLS)


def error_split(rows, log, hit):
    """Errors of a row by cause, per tier: signal 11, signal 9, other signal, exempted step-failed lines, other."""
    s = {t: collections.Counter() for t in TIERS}
    for r in rows:
        if r[8] != "error":
            continue
        p = log.get(r[0])
        if r[0] in hit:
            k = "processing step failed (rescored)"
        elif p is None:
            k = "no adapter log"
        elif int(p[1]) == -11:
            k = "signal 11 (segmentation fault)"
        elif int(p[1]) == -9:
            k = "signal 9 (kill)"
        elif int(p[1]) < 0:
            k = f"signal {-int(p[1])}"
        else:
            k = "other: " + p[5][:60]
        s[r[1]][k] += 1
    return s


def compare(a, b):
    """Tests whose (verdict, answer) differ between two runs; moves by verdict."""
    A = {r[0]: r for r in a}
    B = {r[0]: r for r in b}
    moves = collections.Counter()
    onts = set()
    n = 0
    for t in sorted(set(A) & set(B)):
        if (A[t][8], A[t][7]) != (B[t][8], B[t][7]):
            n += 1
            onts.add(A[t][2])
            moves[(A[t][8], B[t][8])] += 1
    kept = sum(A[t][8] == B[t][8] for t in set(A) & set(B))
    return n, len(onts), moves, kept, len(set(A) & set(B))


def write(path, head, rows):
    path.parent.mkdir(parents=True, exist_ok=True)
    with open(path, "wb") as raw, io.TextIOWrapper(
            gzip.GzipFile(filename="", fileobj=raw, mode="wb", mtime=0), encoding="utf-8", newline="\n") as f:
        f.write("\t".join(head) + "\n")
        for r in rows:
            f.write("\t".join(r) + "\n")


def main():
    out_dir = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else None
    prem = premises()
    keyed = {t for t, p in prem.items() if "HasKey(" in p}
    say(f"manifests: {len(prem):,} scored tests, {len(keyed):,} with HasKey in the premise "
        f"({sum(t.startswith('ce-') for t in keyed):,} minimal / {sum(t.startswith('cov-') for t in keyed):,} coverage)")

    data = {}
    for name in RUNS:
        head, rows, log, dup = load(name)
        hit = affected(log)
        ids = [r[0] for r in rows]
        assert len(ids) == len(set(ids)) == len(prem) and set(ids) == set(prem), name
        data[name] = (head, rows, log, hit, rescore(rows, hit))
        verd = collections.Counter(r[8] for r in rows if r[0] in hit)
        say(f"\n## {name}: {len(rows):,} tests, {len(log):,} adapter log lines ({dup} repeated ids); "
            f"calls under the rule: {len(hit):,} (verdicts as run {dict(sorted(verd.items()))})")

    say("\n## 1. Rows (minimal / coverage): Match | Differ | Unsupp. | Time-out | Error")
    for name in RUNS:
        _, rows, _, _, new = data[name]
        o, n = row_of(rows), row_of(new)
        for t in TIERS:
            assert sum(n[t].values()) == sum(o[t].values())
        say(f"{name:17} as run:   {cells(o)}")
        say(f"{name:17} rescored: {cells(n)}")

    _, rows, log, hit, new = data["0.7.0 table"]
    by_id = {r[0]: r for r in rows}
    # Expected consistency of each premise: its scored consistency test, else implied by a scored
    # non-entailment on the same ontology (an inconsistent premise entails every conclusion).
    cons_exp = {r[2]: "consistent (implied)" for r in rows if r[6] == "not_entailed"}
    cons_exp.update({r[2]: r[6] for r in rows if r[5] in ("ConsistencyTest", "InconsistencyTest")})
    say("\n## 1a. The table's 0.7.0 run: the calls under the rule")
    tc = collections.Counter(by_id[t][1] for t in hit)
    say(f"  per tier: {tc['counterexample']:,} minimal / {tc['coverage']:,} coverage; "
        f"on {len({by_id[t][2] for t in hit}):,} ontologies")
    ec = collections.Counter((by_id[t][8], cons_exp.get(by_id[t][2], "?")) for t in hit)
    say("  verdict as run, by the expected consistency of the premise: "
        + ", ".join(f"{v:,} {k[0]} with premise expected {k[1]}" for k, v in sorted(ec.items())))
    # The log keeps non-info lines only; "... is inconsistent." is an info line, so it is not in the log
    # (the adapter's code path requires it for the exemption). Check every logged line is a step-failed one.
    text_ok = sum(all(x.strip().startswith("{error} >> '") and x.strip().endswith("' processing step failed.")
                      for x in log[t][6].split(" | ")) for t in hit)
    say(f"  every logged non-info line is a \"'<step>' processing step failed.\" error line: {text_ok:,} of {len(hit):,}")
    q = collections.Counter("consistency (consistency command)" if by_id[t][4] == "consistent"
                            else "membership (realisation command)" if "_in_" in by_id[t][4]
                            else "class question (classification command)" for t in hit)
    say(f"  by question kind: {dict(sorted(q.items()))}")

    say("\n## 2a. Tests with a key (HasKey in the premise), 0.7.0 table run")
    for label, rr in (("as run", rows), ("rescored", new)):
        kc = collections.Counter(r[8] for r in rr if r[0] in keyed)
        say(f"  {label}: " + ", ".join(f"{NAMES[v]} {kc[v]:,}" for v in COLS) + f" (sum {sum(kc.values()):,})")
    say(f"  calls under the rule among them: {len(hit & keyed):,}")

    say("\n## 2b. Errors by cause (minimal / coverage)")
    for name in ("0.7.0 table", "189a00b1 table"):
        _, rows_, log_, hit_, new_ = data[name]
        for label, rr in (("as run", rows_), ("rescored", new_)):
            s = error_split(rr, log_, hit_ if label == "rescored" else set())
            keys = sorted(set(s["counterexample"]) | set(s["coverage"]))
            say(f"  {name} {label}: " + "; ".join(f"{k} {s['counterexample'][k]:,}/{s['coverage'][k]:,}" for k in keys))

    say("\n## 2c. Repeat run against the table's run (tests whose verdict or answer changed)")
    for a, b in (("0.7.0 table", "0.7.0 repeat"), ("189a00b1 table", "189a00b1 repeat")):
        for label, ia in (("as run", 1), ("rescored", 4)):
            n, no, moves, kept, both = compare(data[a][ia], data[b][ia])
            mv = ", ".join(f"{NAMES[x]}->{NAMES[y]} {v}" for (x, y), v in sorted(moves.items()) if x != y)
            same = sum(v for (x, y), v in moves.items() if x == y)
            say(f"  {a} vs {b} {label}: {n} tests on {no} ontologies; verdict moves: {mv or 'none'}; "
                f"same verdict, other answer: {same}")

    say("\n## 2d. Raw run against the table's run (tests keeping the outcome)")
    for a, b in (("0.7.0 table", "0.7.0 raw-run"), ("189a00b1 table", "189a00b1 raw-run")):
        for label, ia in (("as run", 1), ("rescored", 4)):
            n, no, moves, kept, both = compare(data[a][ia], data[b][ia])
            say(f"  {a} vs {b} {label}: {kept:,} of {both:,} keep the verdict; {n} change verdict or answer")

    say("\n## 4. Minimal tests without a key that differ at both states")
    hrows = {r[0]: r for r in data["189a00b1 table"][4]}
    for label, rr in (("as run", rows), ("rescored", new)):
        both = {r[0] for r in rr if r[1] == "counterexample" and r[0] not in keyed and r[8] == "fail"
                and hrows[r[0]][8] == "fail"}
        say(f"  {label}: {len(both):,}")

    say("\n## Written")
    for name, short in OUT_NAME.items():
        head, _, _, _, new_ = data[name]
        path = (out_dir / short if out_dir else RUNS[name]) / "results-rescored.tsv.gz"
        write(path, head, new_)
        say(f"  {path.as_posix()}  sha256 {hashlib.sha256(path.read_bytes()).hexdigest()}")
    aff = (out_dir if out_dir else RUNS["0.7.0 table"]) / "affected-0.7.0.tsv"
    with open(aff, "w", encoding="utf-8", newline="\n") as f:
        f.write("test_id\ttier\tontology_id\tquestion\texpected\tverdict_as_run\tadapter_answer\tpremise_expected\n")
        for t in sorted(hit):
            r = by_id[t]
            f.write("\t".join([t, r[1], r[2], r[4], r[6], r[8], log[t][2], cons_exp.get(r[2], "?")]) + "\n")
    say(f"  {aff.as_posix()}  sha256 {hashlib.sha256(aff.read_bytes()).hexdigest()}")


if __name__ == "__main__":
    main()
