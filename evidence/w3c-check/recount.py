"""Recount every number of the W3C check's report from its data files alone.

Usage: recount.py W3C_CHECK_DIR
Reads data/cases.tsv, data/reach.tsv, compare.tsv and models.tsv; prints the counts in the order the report gives
them. It reruns nothing; README.md says how these files were made.
"""
import os
import sys
from collections import Counter

TYPES = ["ConsistencyTest", "InconsistencyTest", "PositiveEntailmentTest", "NegativeEntailmentTest"]


def read_tsv(path):
    with open(path, encoding="utf-8") as f:
        head = f.readline().rstrip("\n").split("\t")
        return [dict(zip(head, l.rstrip("\n").split("\t"))) for l in f if l.strip()]


def main(root):
    cases = read_tsv(os.path.join(root, "data", "cases.tsv"))
    reach = read_tsv(os.path.join(root, "data", "reach.tsv"))
    comp = read_tsv(os.path.join(root, "compare.tsv"))
    models = read_tsv(os.path.join(root, "models.tsv"))
    print("approved DL cases", len(cases), "test rows", len(reach))
    print("\n1. Reach by type (rows): total / strict / premise blank nodes / out")
    for t in TYPES:
        rs = [r for r in reach if r["test_type"] == t]
        strict = sum(1 for r in rs if r["reach"] == "in" and "anon=none" in r["sources"])
        anon = sum(1 for r in rs if r["reach"] == "in" and "anon=premise" in r["sources"])
        print(f"  {t:24s} {len(rs):4d} {strict:4d} {anon:4d} {len(rs) - strict - anon:4d}")
    by_case = {}
    for r in reach:
        by_case.setdefault(r["key"], []).append(r)
    full = [k for k, rs in by_case.items() if all(r["reach"] == "in" for r in rs)]
    full_strict = [k for k in full if all("anon=none" in r["sources"] for r in by_case[k])]
    some = [k for k, rs in by_case.items() if any(r["reach"] == "in" for r in rs) and k not in full]
    print(f"  cases: every row taken {len(full)} (strict {len(full_strict)}), some rows {len(some)}, "
          f"none {len(by_case) - len(full) - len(some)}")
    print("\n2. What stops the rows not taken (first stop per row)")
    for reason, c in Counter(r["reason"] for r in reach if r["reach"] == "out").most_common():
        print(f"  {c:4d}  {reason}")
    print("\n3. Prover against the W3C, rows taken")
    for t in TYPES:
        rs = [r for r in comp if r["test_type"] == t]
        print(f"  {t:24s} " + ", ".join(f"{o} {c}" for o, c in sorted(Counter(r['outcome'] for r in rs).items())))
    print("  all: " + ", ".join(f"{o} {c}" for o, c in sorted(Counter(r["outcome"] for r in comp).items())))
    for scope in ("anon=none", "anon=premise"):
        rs = [r for r in comp if scope in r["sources"]]
        print(f"  {scope}: " + ", ".join(f"{o} {c}" for o, c in sorted(Counter(r['outcome'] for r in rs).items())))
    print("\n4. Evidence of the agreeing rows")
    for e, c in sorted(Counter(r["evidence"] for r in comp if r["outcome"] == "agree").items()):
        print(f"  {c:4d}  {e}")
    print("  by population (proof: any number of proofs, one per negated conclusion axiom):")
    for scope in ("anon=none", "anon=premise"):
        kinds = Counter("proof" if r["evidence"].endswith(("proof", "proofs")) else r["evidence"]
                        for r in comp if r["outcome"] == "agree" and scope in r["sources"])
        taken = sum(1 for r in comp if scope in r["sources"])
        print(f"  {scope}: rows taken {taken}, agree {sum(kinds.values())} = "
              + " + ".join(f"{kinds[k]} {k}" for k in ("proof", "model confirmed", "model unchecked")))
    print("\n5. Printed models and the evaluator")
    for e, c in sorted(Counter(r["evaluator"] for r in models).items()):
        print(f"  {c:4d}  {e}")
    for r in models:
        if r["evaluator"] not in ("confirmed", "unchecked"):
            print("   ", r["key"], r["problem"], r["evaluator"], r["reason"])
    print("\n6. Rows not in agreement")
    for r in comp:
        if r["outcome"] != "agree":
            print("  ", r["key"], r["test_type"], "W3C:", r["w3c"], "prover:", r["prover"], "|", r["evidence"])


if __name__ == "__main__":
    main(sys.argv[1])
