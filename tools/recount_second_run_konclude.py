#!/usr/bin/env python3
"""Recounts the second run's two rows of Konclude at commit 8d2f7874 (command line and OWLlink) from
per-test-results/second-run/konclude-8d2f7874/ (per-test-results/PROTOCOL.md).

Usage: python3 -I tools/recount_second_run_konclude.py        (from the repository root)

For each interface it rebuilds every test's cell from the passes' own tables (passes/<pass>/<phase>/outcomes.tsv.gz):
the pass that gives the cell, its outcome there, and the outcomes of the three attempts alone of every test that did
not match. A test whose three attempts alone agree takes their outcome; any other keeps the pass's. It checks that
<interface>/tests.tsv.gz holds exactly these cells, that the tests are the 44,669 scored tests of the manifests, and
prints each row (coverage tier/minimal examples) beside the stated values. ALL MATCH at the end.
"""

import collections
import gzip
import re
import sys

K = "per-test-results/second-run/konclude-8d2f7874"
COLS = ("pass", "fail", "unsupported", "timeout", "error")
NAMES = ("Match", "Differ", "Unsupported", "Time-out", "Error")
# interface -> passes in order; a later pass's tests replace an earlier one's (the satisfiability questions)
SOURCES = {
    "command-line": [("command-line-pass", "command-line-pass"), ("command-line-sat-pass", "command-line-sat-alone")],
    "owllink": [("owllink-pass", "owllink-alone")],
}
STATED = {
    "command-line": "12,507/13,932 | 1/6 | 15,447/2,776 | 0/0 | 0/0",
    "owllink": "12,508/13,938 | 0/0 | 15,447/2,776 | 0/0 | 0/0",
}
ok = True


def show(what, got, want):
    global ok
    same = got == want
    ok &= same
    print(f"{what:70s} {str(got):48s} {'MATCH' if same else f'DIFFER (stated: {want})'}")


def table(path):
    with gzip.open(path, "rt", encoding="utf-8") as f:
        head = f.readline().rstrip("\n").split("\t")
        return {r[0]: dict(zip(head, r)) for r in (ln.rstrip("\n").split("\t") for ln in f)}


def main():
    scored = set()
    pat = re.compile(r'\s*DataPropertyAssertion\(suite:evidenceStatus :(\S+) ')
    for name in ("gold-coverage.ofn", "gold-counterexample.ofn"):
        for line in open(f"manifests/{name}", encoding="utf-8"):
            m = pat.match(line)
            if m:
                scored.add(m.group(1))
    for interface, sources in SOURCES.items():
        cell = {}
        for pass_dir, alone_dir in sources:
            whole = table(f"{K}/passes/{pass_dir}/whole/outcomes.tsv.gz")
            att = [table(f"{K}/passes/{alone_dir}/alone-a{k}/outcomes.tsv.gz") for k in (1, 2, 3)]
            for tid, w in whole.items():
                cell[tid] = (pass_dir, w["outcome"], w["answer"], [a[tid]["outcome"] if tid in a else "" for a in att])
        staged = table(f"{K}/{interface}/tests.tsv.gz")
        count = {t: collections.Counter() for t in ("coverage", "minimal")}
        same_rows, rerun, changes, not_rerun_nonmatch = True, 0, 0, 0
        for tid, (pass_dir, o, ans, a) in cell.items():
            agree = all(a) and len(set(a)) == 1
            out = a[0] if agree else o
            rerun += bool(all(a))
            changes += bool(any(a)) and not agree
            not_rerun_nonmatch += o != "pass" and not all(a)
            count["coverage" if tid.startswith("cov-") else "minimal"][out] += 1
            s = staged.get(tid, {})
            same_rows &= (s.get("pass"), s.get("outcome_in_pass"), s.get("answer_in_pass"), s.get("attempt_1_alone"),
                          s.get("attempt_2_alone"), s.get("attempt_3_alone"), s.get("outcome")) == (
                              pass_dir, o, ans, *a, out)
        print(f"{interface}:")
        show("  tests = the scored tests of the manifests / tests.tsv.gz holds each cell",
             (len(cell), set(cell) == scored, same_rows and len(staged) == len(cell)), (44669, True, True))
        show("  non-matches without three attempts alone / attempts that change", (not_rerun_nonmatch, changes), (0, 0))
        print(f"  tests rerun alone three times: {rerun:,}")
        row = " | ".join(f"{count['coverage'][k]:,}/{count['minimal'][k]:,}" for k in COLS)
        show("  row (" + ", ".join(NAMES) + "; coverage/minimal)", row, STATED[interface])
        others = {k for t in count.values() for k in t} - set(COLS)
        show("  outcomes outside the five columns", sorted(others), [])
    print("ALL MATCH" if ok else "SOMETHING DIFFERS")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
