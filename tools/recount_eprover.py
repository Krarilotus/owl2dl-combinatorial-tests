#!/usr/bin/env python3
"""Recounts the paper's numbers on the second prover, E 3.5.14 (section "Evidence and Its Checks",
paragraph "Second prover"), from evidence/e-prover/ and the manifests.

Usage: python3 -I tools/recount_eprover.py        (from the repository root)

Checks: the 4,771 problems are exactly the scored tests resting on a proof; E's verdicts at 60 s and on the five
left at 300 s; the five lie on c1024 and c2854 and are coverage tests; the run open5 on those five without a memory
limit of E's own (the released problems, one proved, four without a verdict, so 4,767 and 4); the 300 controls are the sample the README
names, drawn again here from the seed, all model-backed; E's verdicts on them; and the limits and version as the
run's summaries record them. ALL MATCH at the end.
"""

import collections
import csv
import hashlib
import random
import re
import sys

E = "evidence/e-prover"
ok = True


def show(what, got, want):
    global ok
    same = got == want
    ok &= same
    print(f"{what:76s} {str(got):22s} {'MATCH' if same else f'DIFFER (paper: {want})'}")


def table(path):
    with open(path, encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE))


def main():
    status = {}
    pat = re.compile(r'\s*DataPropertyAssertion\(suite:evidenceStatus :(\S+) "(.*)"\^\^xsd:string\)\s*$')
    for name in ("gold-coverage.ofn", "gold-counterexample.ofn"):
        for line in open(f"manifests/{name}", encoding="utf-8"):
            m = pat.match(line)
            if m:
                status[m.group(1)] = m.group(2)
    proved = sorted(t for t, s in status.items() if s == "proved")
    models = sorted(t for t, s in status.items() if s == "model-found")

    sel = [r["test_id"] for r in table(f"{E}/selection/proved_4771.tsv")]
    show("problems given to E = the scored tests resting on a proof", (len(sel), sorted(sel) == proved), (4771, True))
    p60 = table(f"{E}/runs/proved60_results.tsv")
    c = collections.Counter(r["status_class"] for r in p60)
    show("at 60 s: problems / unsatisfiable / satisfiable / no decision",
         (len(p60), c["unsatisfiable"], c["satisfiable"], c["no_decision"]), (4771, 4766, 0, 5))
    left = [r for r in p60 if r["status_class"] == "no_decision"]
    show("  the five without a decision: SZS status / exit code", sorted({(r["szs_status"], r["rc"]) for r in left}), [("GaveUp", "9")])
    show("  their ontologies / all coverage tests", (sorted({r["ontologyId"] for r in left}), all(r["tier"] == "coverage" for r in left)),
         (["c1024", "c2854"], True))
    unsat = {r["test_id"] for r in p60 if r["status_class"] == "unsatisfiable"}
    d218 = [r["test_id"] for r in table("docs/derivations-218.tsv")]
    show("Shared Answers Contradicted by Proofs: the 218 tests of docs/derivations-218.tsv / E found each unsatisfiable",
         (len(d218), all(t in unsat for t in d218)), (218, True))
    p300 = table(f"{E}/runs/proved300_results.tsv")
    c = collections.Counter(r["status_class"] for r in p300)
    show("the five again at 300 s: problems / the same tests / no decision",
         (len(p300), sorted(r["test_id"] for r in p300) == sorted(r["test_id"] for r in left), c["no_decision"]), (5, True, 5))

    o5 = table(f"{E}/runs/open5/results.tsv")
    path_of = {f'{r["ontologyId"]}-{r["question"]}.p': r["p_relpath"] for r in left}
    same = all(r["problem"] in path_of and
               hashlib.sha256(open(path_of[r["problem"]], "rb").read()).hexdigest() == r["p_sha256"] for r in o5)
    show("open5: problems / the five left open / each the released .p file (SHA-256)",
         (len(o5), sorted(r["problem"] for r in o5) == sorted(path_of), same), (5, True, True))
    proved_o5 = sorted(r["problem"] for r in o5 if (r["szs_status"], r["rc"]) == ("Unsatisfiable", "0"))
    gave_up = [r for r in o5 if (r["szs_status"], r["rc"]) == ("GaveUp", "9")]
    show("open5: proved / ended without a verdict (GaveUp, exit 9, 'Schedule exhausted')",
         (proved_o5, sorted(r["problem"] for r in gave_up), all("Schedule exhausted" in r["last_lines"] for r in gave_up)),
         (["c1024-consistent.p"], ["c2854-B_sub_A.p", "c2854-Top_sub_A.p", "c2854-a_in_A.p", "c2854-b_in_A.p"], True))
    show("open5: none stopped by the guard / peak memory within the 19 GiB cap (MB)",
         (all(r["killed"] == "" for r in o5), max(int(r["peak_rss_mb"]) for r in o5) <= 19 * 1024), (True, True))
    show("E's verdicts on the 4,771: unsatisfiable / without a verdict",
         (len(unsat) + len(proved_o5), len(gave_up)), (4767, 4))
    v5 = open(f"{E}/runs/open5/version.txt", encoding="utf-8").read()
    show("open5: E's version", v5.startswith("E 3.5.14 "), True)

    ctl = [r["test_id"] for r in table(f"{E}/selection/control_300.tsv")]
    draw = random.Random(20261212).sample(models, 300)
    show("controls: model-backed tests / drawn again with seed 20261212 / the same 300",
         (len(models), len(draw), sorted(draw) == sorted(ctl)), (39898, 300, True))
    c60 = table(f"{E}/runs/control60_results.tsv")
    c = collections.Counter(r["status_class"] for r in c60)
    show("controls at 60 s: problems / unsatisfiable / satisfiable / no decision",
         (len(c60), c["unsatisfiable"], c["satisfiable"], c["no_decision"]), (300, 0, 294, 6))
    c300 = table(f"{E}/runs/control300_results.tsv")
    c = collections.Counter(r["status_class"] for r in c300)
    show("the six again at 300 s: problems / unsatisfiable", (len(c300), c["unsatisfiable"]), (6, 0))

    limits = set()
    for b in ("proved60", "proved300", "control60", "control300"):
        text = open(f"{E}/runs/{b}_summary.txt", encoding="utf-8").read()
        m = re.search(r"Timeout per problem: (\d+) s, memory cap: (\d+) MB \(prlimit --as=(\d+) MB\)", text)
        limits.add((b, m.group(1), m.group(2), m.group(3)))
    show("limits per batch: 60 s, then 300 s; memory 1,536 MB within an address space of 2,048 MB",
         sorted(limits), sorted({("proved60", "60", "1536", "2048"), ("proved300", "300", "1536", "2048"),
                                 ("control60", "60", "1536", "2048"), ("control300", "300", "1536", "2048")}))
    v = open(f"{E}/runs/proved60_version.txt", encoding="utf-8").read()
    show("E's version", v.startswith("E 3.5.14 "), True)
    print("ALL MATCH" if ok else "SOMETHING DIFFERS")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
