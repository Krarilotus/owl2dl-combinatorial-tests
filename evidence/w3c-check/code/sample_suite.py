"""Draw a sample of the suite's own scored entailment tests, laid out like the W3C cases, to check the entailment
wrapper (w3clib.negations) against the suite's recorded answers before it is trusted on the W3C rows.

Usage: sample_suite.py MANIFEST_DIR OUT_ROOT PER_STRATUM SEED
Strata: tier (coverage, counterexample) x type (PositiveEntailmentTest, NegativeEntailmentTest); PER_STRATUM tests
from each, drawn with random.Random(SEED).sample over the stratum in manifest order. Writes
OUT_ROOT/data/cases.tsv and OUT_ROOT/data/cases/<test id>/{premise,conclusion|nonconclusion}.ofn, which
classify.py and compare.py read as they read the W3C cases ("w3c" there means the suite's recorded answer).
"""
import os
import random
import re
import sys

DPA = re.compile(r'^DataPropertyAssertion\(([\w:]+) :(\S+) "((?:[^"\\]|\\.)*)"(?:\^\^xsd:string)?\)$')
UNESC = re.compile(r"\\(.)")
TYPES = ("PositiveEntailmentTest", "NegativeEntailmentTest")


def tests(path):
    cur = None
    with open(path, encoding="utf-8") as fh:
        for line in fh:
            s = line.strip()
            if s.startswith("Declaration(NamedIndividual(:"):
                if cur:
                    yield cur
                cur = {"id": s[len("Declaration(NamedIndividual(:"):-2]}
            elif cur is not None:
                if s.startswith("ClassAssertion(test:"):
                    cur["type"] = s.split("(", 1)[1].split()[0][len("test:"):]
                else:
                    m = DPA.match(s)
                    if m:
                        cur[m.group(1)] = UNESC.sub(r"\1", m.group(3))
    if cur:
        yield cur


def main(mdir, out, per, seed):
    rng = random.Random(int(seed))
    rows = []
    for tier, fname in (("coverage", "gold-coverage.ofn"), ("counterexample", "gold-counterexample.ofn")):
        all_t = [t for t in tests(os.path.join(mdir, fname)) if t.get("type") in TYPES]
        for ttype in TYPES:
            stratum = [t for t in all_t if t["type"] == ttype]
            for t in rng.sample(stratum, min(int(per), len(stratum))):
                d = os.path.join(out, "data", "cases", t["id"])
                os.makedirs(d, exist_ok=True)
                with open(os.path.join(d, "premise.ofn"), "w", encoding="utf-8", newline="\n") as f:
                    f.write(t["test:fsPremiseOntology"])
                role = "conclusion" if ttype == "PositiveEntailmentTest" else "nonconclusion"
                text = t["test:fsConclusionOntology" if role == "conclusion" else "test:fsNonConclusionOntology"]
                with open(os.path.join(d, role + ".ofn"), "w", encoding="utf-8", newline="\n") as f:
                    f.write(text)
                rows.append((t["id"], t["id"], ttype, "DIRECT", f"premise.ofn,{role}.ofn"))
            print(tier, ttype, "stratum", len(stratum))
    with open(os.path.join(out, "data", "cases.tsv"), "w", encoding="utf-8", newline="\n") as f:
        f.write("key\tidentifier\ttypes\tsemantics\tfiles\n")
        for r in rows:
            f.write("\t".join(r) + "\n")
    print("sampled", len(rows))


if __name__ == "__main__":
    main(*sys.argv[1:5])
