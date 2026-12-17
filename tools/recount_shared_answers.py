#!/usr/bin/env python3
"""Recounts the paper's statement that HermiT, Openllet and JFact gave the same answers on the 218 tests of
docs/derivations-218.tsv, and on the ten of docs/derivations-10.tsv, in each attempt of the second run.

Usage: python3 -I tools/recount_shared_answers.py     (from the repository root)

For each test of the two tables:
  - the first run (per-test-results/<system>/results.tsv.gz): HermiT, Openllet and JFact gave one shared answer,
    and it differs from the expected answer that the proof gives;
  - the second run (per-test-results/second-run/<system>/calls.jsonl.gz): each of the three systems has three
    valid attempts, and each attempt's outcome is that shared answer (read by tools/recount_second_run.py's rule:
    an answer, a crash, a refusal, no answer or a memory stop of ours).
Prints each count beside the stated one, every attempt that differs, and ALL MATCH or SOMETHING DIFFERS (exit 1).
"""

import collections
import csv
import importlib.util
import os
import sys

SYSTEMS = ("hermit", "openllet", "jfact")
TABLES = {"218": "docs/derivations-218.tsv", "10": "docs/derivations-10.tsv"}
STATED = {
    "218": {"tests": 218, "by type": "InconsistencyTest 212, PositiveEntailmentTest 6",
            "one shared first-run answer, not the expected one": 218,
            "attempts checked (3 systems x 3 attempts)": 1962,
            "tests with the shared answer in every attempt of all three": 218},
    "10": {"tests": 10, "by type": "InconsistencyTest 8, PositiveEntailmentTest 2",
           "one shared first-run answer, not the expected one": 10,
           "attempts checked (3 systems x 3 attempts)": 90,
           "tests with the shared answer in every attempt of all three": 10},
}

spec = importlib.util.spec_from_file_location(
    "rsr", os.path.join(os.path.dirname(os.path.abspath(__file__)), "recount_second_run.py"))
rsr = importlib.util.module_from_spec(spec)
spec.loader.exec_module(rsr)


def table(path):
    with open(path, encoding="utf-8", newline="") as fh:
        return list(csv.DictReader(fh, delimiter="\t"))


def main():
    first = {s: rsr.first_run(s) for s in SYSTEMS}
    att = {s: rsr.attempts(f"{rsr.ROOT}/second-run/{s}/calls.jsonl.gz") for s in SYSTEMS}
    ok = True
    for name, path in TABLES.items():
        rows = table(path)
        got = collections.OrderedDict()
        got["tests"] = len(rows)
        types = collections.Counter(r["test_type"] for r in rows)
        got["by type"] = ", ".join(f"{k} {n}" for k, n in sorted(types.items()))
        shared_ok, checked, stable = 0, 0, 0
        for r in rows:
            tid = r["test_id"]
            answers = {first[s][tid]["reasoner_answer"] for s in SYSTEMS}
            expected = first[SYSTEMS[0]][tid]["expected"]
            if len(answers) == 1 and expected not in answers:
                shared_ok += 1
            else:
                print(f"  {tid}: first-run answers {sorted(answers)}, expected {expected}")
            shared = sorted(answers)[0]
            all_same = True
            for s in SYSTEMS:
                outs = att[s].get(tid, [])
                checked += len(outs)
                if outs != ["answer:" + shared] * rsr.ATTEMPTS:
                    all_same = False
                    print(f"  {tid} {s}: attempts {outs}, first-run answer {shared}")
            stable += all_same
        got["one shared first-run answer, not the expected one"] = shared_ok
        got["attempts checked (3 systems x 3 attempts)"] = checked
        got["tests with the shared answer in every attempt of all three"] = stable
        print(f"the {name} tests ({path}):")
        for k, v in got.items():
            same = v == STATED[name][k]
            ok &= same
            print(f"  {k:62s} {str(v):50s} {'MATCH' if same else 'DIFFER (stated: %s)' % STATED[name][k]}")
    print("ALL MATCH" if ok else "SOMETHING DIFFERS")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
