#!/usr/bin/env python3
"""Recounts the paper's sentence (section "Reasoners on the Quick Core"): "NRESE 1.5.0 gives the same answers
as release 0.1.0 on every ontology of the complete tier".

Usage: python3 -I tools/recount_survey.py RECORD/answers-nrese-0.1.0.tsv.gz      (from the repository root)
RECORD is the complete tier's dataset record (its answers-nrese-0.1.0.tsv.gz: NRESE 0.1.0's answers, the build that
selected the examples). per-test-results/nrese/survey-1.5.0/answers.tsv.gz holds NRESE 1.5.0's answers from
scope_check (commands.txt). Both have one line per ontology: index, answer code (consistency and the ten
other questions), certificate kinds, milliseconds. Checks that the staged file is the run's three slices
(slices.sha256), that both cover the same ontologies, and compares the answer codes; certificates and times
are counted, not required to agree. Prints each number beside the paper's with MATCH or DIFFER, and ALL MATCH.
"""

import collections
import gzip
import hashlib
import sys

S = "per-test-results/nrese/survey-1.5.0/"
ok = True


def check(label, got, want):
    global ok
    same = got == want
    ok &= same
    print(f"{label:78s} {str(got):30s} {'MATCH' if same else 'DIFFER (paper: ' + str(want) + ')'}")


def main():
    record = sys.argv[1]
    new = gzip.open(S + "answers.tsv.gz", "rb").read().splitlines(keepends=True)
    want = dict(reversed(ln.split()) for ln in open(S + "slices.sha256", encoding="utf-8") if ln.strip())
    cuts = (("a", 0, 920000), ("b", 920000, 1840000), ("c", 1840000, len(new)))
    check("staged answers are the run's three slices (SHA-256 of each)",
          all(hashlib.sha256(b"".join(new[i:j])).hexdigest() == want[f"ours-v150-{s}.tsv"] for s, i, j in cuts), True)
    new = [ln.decode().rstrip("\n").split("\t") for ln in new]
    with gzip.open(record, "rt", encoding="utf-8") as f:
        old = [ln.rstrip("\n").split("\t") for ln in f if ln.strip()]
    check("ontologies in the record (0.1.0) / in the 1.5.0 run", (len(old), len(new)), (2761335, 2761335))
    check("both list the indices 0 .. n-1 in order",
          all(int(o[0]) == k == int(n[0]) for k, (o, n) in enumerate(zip(old, new))), True)
    code = sum(o[1] != n[1] for o, n in zip(old, new))
    check("Complete tier: ontologies on which NRESE 1.5.0's answer code differs from 0.1.0's (all eleven answers compared)", code, 0)
    cert = [(o[2], n[2]) for o, n in zip(old, new) if o[2] != n[2]]
    print(f"{'ontologies whose certificate kinds differ (counted, not a claim)':78s} {len(cert)}")
    pos = collections.Counter()
    for a, b in cert:
        for x, y in zip(a, b):
            if x != y:
                pos[f"{x}->{y}"] += 1
    print(f"{'  certificate-kind changes, per question (0.1.0 -> 1.5.0)':78s} {dict(pos.most_common())}")
    print("ALL MATCH" if ok else "SOMETHING DIFFERS")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
