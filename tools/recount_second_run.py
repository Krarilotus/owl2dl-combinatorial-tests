#!/usr/bin/env python3
"""Recounts the second run's rows made from the first run's results and the attempts of the second run
(per-test-results/second-run/<system>/; per-test-results/PROTOCOL.md, "How a second-run row is made").

Usage: python3 -I tools/recount_second_run.py [SYSTEM ...]   (from the repository root; default: every system)

How a cell is made, per test:
  - a test the system matched in the first run keeps that outcome (Match);
  - every other test that did not reach the first run's time limit ran again three times (alone for HermiT, JFact
    and KM; side by side for rustdl and Openllet); its attempts are in <system>/calls.jsonl.gz. Each attempt's
    outcome is the answer it gave, its crash (the exception's name, or the exit code), its refusal (unsupported),
    "no answer" (the time limit, after the processor-time test), or a stop by a memory limit of ours;
    - three attempts with the same outcome give that outcome's column: Match or Differ for an answer, Error for a
      crash, Unsupported for a refusal;
    - attempts that disagree give Varies;
    - an attempt stopped by a memory limit of ours gives "Stopped by our setup";
    - a test with fewer valid attempts than its rule asks gives Incomplete; a first-run time-out whose time-out
      population has not run yet is Incomplete too.
For each system it rebuilds every cell from per-test-results/<system>/results.tsv.gz (the first run) and the calls,
checks that <system>/tests.tsv.gz holds exactly these cells and that the tests are the 44,669 scored tests, and
prints the row beside the stated one. ALL MATCH at the end. Konclude's rows, made in another form, have their own
recount (tools/recount_second_run_konclude.py).
"""

import collections
import csv
import gzip
import json
import re
import sys

ROOT = "per-test-results"
COLS = ("Match", "Differ", "Unsupported", "Time-out", "Error", "Stopped by our setup", "Incomplete", "Varies")
# system -> the row as stated (coverage tier/minimal examples, the columns above)
STATED = {
    "hermit": "27,946/16,431 | 4/283 | 0/0 | 0/0 | 5/0 | 0/0 | 0/0 | 0/0",
    "jfact": "27,365/13,384 | 55/729 | 0/0 | 0/0 | 43/2 | 0/0 | 492/2,588 | 0/11",
    "nrese": "27,955/16,714 | 0/0 | 0/0 | 0/0 | 0/0 | 0/0 | 0/0 | 0/0",
    "km": "16,462/15,568 | 34/0 | 10,480/1,078 | 0/0 | 0/0 | 0/0 | 979/68 | 0/0",
    "rustdl": "7,134/11,856 | 24/48 | 20,797/4,810 | 0/0 | 0/0 | 0/0 | 0/0 | 0/0",
    "openllet": "27,292/5,728 | 180/10,724 | 0/0 | 0/0 | 190/0 | 0/0 | 290/262 | 3/0",
}
ATTEMPTS = 3
HEADER = ["test_id", "tier", "question", "expected", "first_run_verdict", "first_run_answer",
          "attempt_1", "attempt_2", "attempt_3", "class", "cell"]
EXC = re.compile(r"\b((?:[a-z_$][\w$]*\.)+[A-Z][\w$]*(?:Exception|Error))\b")
HEAP_OOM = re.compile(r"java\.lang\.OutOfMemoryError: (Java heap space|GC overhead limit exceeded)")
NORM = [(re.compile(r"<[^>]*>|https?://\S+"), "<IRI>"), (re.compile(r"/[\w./-]+"), "<PATH>"),
        (re.compile(r"\b\d+\b"), "N"), (re.compile(r"\s+"), " ")]
csv.field_size_limit(10**8)
ok = True


def norm(s):
    for p, r in NORM:
        s = p.sub(r, s)
    return s.strip()


def outcome(r):
    """One attempt's outcome, from the driver's record of the call."""
    if r.get("memory_exceeded_gib"):
        return f"memory:{r.get('setup_stop') or 'driver stop'} ({r['memory_exceeded_gib']} GiB)"
    if HEAP_OOM.search((r.get("java_err") or "") + "\n" + (r.get("stderr") or "")):
        return "memory:Java heap exhausted"
    v = r["verdict"]
    if v in ("pass", "fail"):
        return "answer:" + r["answer"]
    if v == "timeout":
        return "no-answer"
    if v == "unsupported":
        err = (r.get("stderr") or "").strip().splitlines()
        return "refusal:" + norm(err[0] if err else r["row"][12])[:120]
    m = EXC.search((r.get("java_err") or "") + "\n" + (r.get("stderr") or ""))
    return "crash:" + (m.group(1) if m else f"rc {r['rc']}")


def cell(first, outs):
    """(class, column) of a test from its first-run row and its attempts' outcomes."""
    if first["verdict"] == "pass":
        return "first-run match", "Match"
    if any(o.startswith("memory:") for o in outs):
        return "stopped by our setup", "Stopped by our setup"
    if first["verdict"] == "timeout" and not outs:
        return "time-out population not yet run", "Incomplete"
    if outs == ["no-answer"]:
        return "no answer", "Time-out"
    if len(outs) < ATTEMPTS:
        return "incomplete", "Incomplete"
    if len(set(outs)) > 1:
        return "changes between attempts", "Varies"
    kind, _, rest = outs[0].partition(":")
    if kind == "answer":
        return ("stable match", "Match") if rest == first["expected"] else ("stable difference", "Differ")
    return {"crash": ("crash that reproduces", "Error"), "refusal": ("stable refusal", "Unsupported"),
            "no-answer": ("no answer", "Time-out")}[kind]


def first_run(system):
    with gzip.open(f"{ROOT}/{system}/results.tsv.gz", "rt", encoding="utf-8", newline="") as f:
        return {r["test_id"]: r for r in csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE)}


def attempts(path):
    """test -> [outcome of attempt 1, 2, 3] from a calls file (void calls are not attempts)."""
    by = collections.defaultdict(dict)
    try:
        f = gzip.open(path, "rt", encoding="utf-8")
    except FileNotFoundError:
        return {}
    with f:
        for line in f:
            r = json.loads(line)
            if not r.get("void"):
                by[r["test"]][r["attempt"]] = outcome(r)
    return {t: [a[k] for k in sorted(a)] for t, a in by.items()}


def build(system):
    """Every test's row of <system>/tests.tsv.gz, rebuilt."""
    first = first_run(system)
    att = attempts(f"{ROOT}/second-run/{system}/calls.jsonl.gz")
    rows = []
    for tid in sorted(first):
        r = first[tid]
        outs = att.get(tid, []) if r["verdict"] != "pass" else []
        cls, col = cell(r, outs)
        tier = "coverage" if r["tier"] == "coverage" else "minimal"
        rows.append([tid, tier, r["question"], r["expected"], r["verdict"], r["reasoner_answer"],
                     *(outs + [""] * ATTEMPTS)[:ATTEMPTS], cls, col])
    stray = sorted(set(att) - {t for t, r in first.items() if r["verdict"] != "pass"})
    return rows, stray


def show(what, got, want):
    global ok
    same = got == want
    ok &= same
    print(f"{what:66s} {str(got):60s} {'MATCH' if same else f'DIFFER (stated: {want})'}")


def scored_tests():
    pat = re.compile(r'\s*DataPropertyAssertion\(suite:evidenceStatus :(\S+) ')
    ids = set()
    for name in ("gold-coverage.ofn", "gold-counterexample.ofn"):
        for line in open(f"manifests/{name}", encoding="utf-8"):
            m = pat.match(line)
            if m:
                ids.add(m.group(1))
    return ids


def main():
    scored = scored_tests()
    systems = sys.argv[1:] or list(STATED)
    unknown = [s for s in systems if s not in STATED]
    if unknown:
        sys.exit(f"no stated row for {unknown}; systems: {', '.join(STATED)}")
    for system in systems:
        stated = STATED[system]
        rows, stray = build(system)
        with gzip.open(f"{ROOT}/second-run/{system}/tests.tsv.gz", "rt", encoding="utf-8") as f:
            staged = [ln.rstrip("\n").split("\t") for ln in f]
        print(f"{system}:")
        show("  tests = the scored tests / tests.tsv.gz holds each rebuilt cell",
             (len(rows), {r[0] for r in rows} == scored, staged == [HEADER] + rows), (44669, True, True))
        show("  attempts of tests that the first run matched", stray, [])
        c = {t: collections.Counter() for t in ("coverage", "minimal")}
        for r in rows:
            c[r[1]][r[10]] += 1
        print("  classes: " + ", ".join(f"{k} {n:,}" for k, n in sorted(collections.Counter(r[9] for r in rows).items())))
        show("  row (" + ", ".join(COLS) + ")",
             " | ".join(f"{c['coverage'][k]:,}/{c['minimal'][k]:,}" for k in COLS), stated)
    print("ALL MATCH" if ok else "SOMETHING DIFFERS")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
