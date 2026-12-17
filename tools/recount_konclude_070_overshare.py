#!/usr/bin/env python3
"""Recounts Konclude 0.7.0's 103 over-share tests of the second run (per-test-results/second-run/konclude-0.7.0/overshare/).

Usage: python3 -I tools/recount_konclude_070_overshare.py        (from the repository root)

Each of the 103 tests (coverage tier/minimal examples) was asked once alone (per-test-results/PROTOCOL.md: 600 s per
call, a time-out needs 540 s of processor time, 22 GiB container). From each ontology folder's outcomes.tsv.gz,
measure.tsv.gz, results.tsv.gz and adapter-log.tsv.gz it rebuilds every test's outcome and checks:
  - the tests are 103 distinct scored tests of the manifests, each once, in the folder of its own ontology;
  - each call ran alone; a call stopped by our setup has its adapter log line, a time-out has none (the runner
    stopped the adapter) and its measure line says "deadline";
  - "setup" (stopped by our setup): the call has a memory kill of the container;
  - "timeout": the call reached 600 s with at least 540 s of processor time and no memory kill;
  - no call gave an answer (results.tsv.gz: no entailed, not_entailed, consistent or inconsistent);
  - calls.tsv holds the same outcome, wall and processor seconds for every test.
Prints the counts beside the stated ones; ALL MATCH at the end.
"""

import collections
import gzip
import os
import re
import sys

D = "per-test-results/second-run/konclude-0.7.0/overshare"
TEST = re.compile(r"^\s*ClassAssertion\(test:\w+Test\s+:((cov|ce)-[a-z][0-9]+-\w+)\)\s*$")
STATED = {"tests": "74/29", "setup": "74/16", "timeout": "0/13", "answered": "0/0"}
ANSWERS = {"entailed", "not_entailed", "consistent", "inconsistent"}
ok = True


def show(what, got, want):
    global ok
    same = got == want
    ok &= same
    print(f"{what:60s} {str(got):14s} {'MATCH' if same else f'DIFFER (stated: {want})'}")


def table(path):
    with gzip.open(path, "rt", encoding="utf-8") as f:
        head = f.readline().rstrip("\n").split("\t")
        for line in f:
            yield dict(zip(head, line.rstrip("\n").split("\t")))


def tier(t):
    return "coverage" if t.startswith("cov-") else "minimal"


def pair(counter):
    return f"{counter['coverage']:,}/{counter['minimal']:,}"


def main():
    scored = set()
    for m in ("coverage", "counterexample"):
        with open(f"manifests/gold-{m}.ofn", encoding="utf-8") as f:
            scored |= {g.group(1) for g in map(TEST.match, f) if g}
    out, seen, bad = {}, collections.Counter(), []
    counts = collections.defaultdict(collections.Counter)
    for folder in sorted(os.listdir(D)):
        p = os.path.join(D, folder)
        if not os.path.isdir(p):
            continue
        meas = {r["test_id"]: r for r in table(f"{p}/measure.tsv.gz")}
        res = {r["test_id"]: r for r in table(f"{p}/results.tsv.gz")}
        log = {r["test_id"]: r for r in table(f"{p}/adapter-log.tsv.gz")}
        for r in table(f"{p}/outcomes.tsv.gz"):
            t = r["test_id"]
            seen[t] += 1
            m = meas.get(t, {})
            if not t.startswith(folder + "-") or t not in scored or m.get("mode") != "alone":
                bad.append(f"{t}: folder, manifest or alone")
            # A call ended by its memory kill leaves the adapter's log line; one ended at the deadline does not (the
            # runner stops the adapter itself), and its measure line says "deadline".
            if r["outcome"] == "setup" and not (r["container_oom_kill"] == "1" and m.get("container_oom_kill") == "1"
                                                and t in log):
                bad.append(f"{t}: setup without a container memory kill or an adapter log line")
            if r["outcome"] == "timeout" and not (int(r["wall_ms"]) >= 600000 and int(r["cpu_ms"]) >= 540000
                                                  and r["container_oom_kill"] == "0" and r["oom_kill"] == "0"
                                                  and m.get("status") == "deadline" and t not in log):
                bad.append(f"{t}: time-out without its proof")
            if r["outcome"] not in ("setup", "timeout"):
                bad.append(f"{t}: outcome {r['outcome']}")
            answered = res.get(t, {}).get("reasoner_answer") in ANSWERS
            out[t] = (r["outcome"], round(int(r["wall_ms"]) / 1000, 1), round(int(r["cpu_ms"]) / 1000, 1))
            counts["tests"][tier(t)] += 1
            counts[r["outcome"]][tier(t)] += 1
            counts["answered"][tier(t)] += answered
    with open(f"{D}/calls.tsv", encoding="utf-8") as f:
        head = f.readline().rstrip("\n").split("\t")
        calls = {r["test"]: r for r in (dict(zip(head, ln.rstrip("\n").split("\t"))) for ln in f)}
    same = set(calls) == set(out) and all(
        (c["outcome"], float(c["wall_s"]), float(c["cpu_s"])) == out[t] for t, c in calls.items())
    for k, want in STATED.items():
        show(f"tests {k} (coverage/minimal)", pair(counts[k]), want)
    show("each test once, in its ontology's folder, scored, alone, logged, rules hold", (max(seen.values()), bad), (1, []))
    show("calls.tsv equals the folders (outcome, wall s, processor s)", same, True)
    print("ALL MATCH" if ok else "SOMETHING DIFFERS")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
