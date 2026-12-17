#!/usr/bin/env python3
"""Rebuild questions-without-finite-witnesses.tsv from the dataset record and the quick core's manifests.

Usage (Python 3.8 or later, standard library only):

    python3 -I build_questions_table.py <dataset record folder> <manifests folder> <out.tsv>

<dataset record folder>  holds undecided.tsv and scope-4-4-4.tsv.xz (the complete tier's record)
<manifests folder>       the quick core's manifests/: observations.ofn, gold-coverage.ofn, gold-counterexample.ofn

What it does, with the reasons in questions-without-finite-witnesses.md:
1. Takes the complete tier's undecided questions (undecided.tsv) and each ontology's axioms (scope-4-4-4.tsv.xz).
2. Takes the quick core's undecided questions from observations.ofn: the consistency question of an ontology
   without any scored test (except c2413, whose inconsistency proof was set aside), and an entailment question of an
   ontology whose other ten questions are scored.
3. Assigns each ontology its group by the exact shape of its logical axioms; stops (exit 1) on any ontology that
   fits no group, on a minimal example that equals no complete-tier ontology, or on an expected answer that a scored
   test of the quick core contradicts.
4. Writes one row per ontology: identifier, the ontology it equals, group, form, filler, whether it stays inside
   OWL 2 DL on the stricter reading of the global restrictions, the undecided questions, and the expected answer to
   each of the eleven questions.
"""

import collections
import lzma
import os
import re
import sys

QUESTIONS = ["consistency", "A_sat", "B_sat", "A_sub_B", "B_sub_A", "T_sub_A", "T_sub_B",
             "a_in_A", "a_in_B", "b_in_A", "b_in_B"]
SUITE_Q = {"consistent": "consistency", "Top_sub_A": "T_sub_A", "Top_sub_B": "T_sub_B"}
# Expected answers. Every ontology of the table is consistent, A and B are satisfiable in it, and none of the eight
# inclusions or memberships is entailed (questions-without-finite-witnesses.md, "The answers to all eleven questions").
EXPECTED = ["consistent", "satisfiable", "satisfiable"] + ["not entailed"] * 8

SHAPE = re.compile(
    r"^ObjectProperty(Domain|Range)\(owl:topObjectProperty "
    r"(ObjectMinCardinality|ObjectExactCardinality|ObjectSomeValuesFrom)\((?:(\d) )?(ObjectInverseOf\(:r\)|:r) (.*)\)\)"
    r"(?: (FunctionalObjectProperty|InverseFunctionalObjectProperty)\(:r\))?$")
G1_FILLERS = {"owl:Thing", ":A", "ObjectHasValue(:s :a)", "ObjectHasValue(owl:topObjectProperty :a)",
              "ObjectHasSelf(:s)", 'DataHasValue(:d "0"^^xsd:integer)', 'DataHasValue(:d "1"^^xsd:integer)'}
G2_FILLER = re.compile(r"^Object(Max|Exact)Cardinality\(1 :r (owl:Thing|ObjectHasValue\(owl:topObjectProperty :a\))\)$")
# the three ontologies of the coverage tier (manifest tier "coverage"), each with its own argument (sections G4, G5, G6)
COVERAGE = {"c0067": ("G4", "six axioms, see section G4"), "c2426": ("G5", "five axioms, see section G5"),
            "c0381": ("G6", "five axioms, see section G6")}
COVERAGE_STRICT = {"c0067": "yes", "c2426": "no", "c0381": "yes"}
A = re.compile(r'\s*(?:Data|Object)PropertyAssertion\((suite|test):(\w+) :(\S+) "?(.*?)"?(?:\^\^xsd:string)?\)\s*$')
TYPE = re.compile(r"\s*ClassAssertion\(test:(\w+Test) :(\S+)\)\s*$")


def axioms_of(ontology_text):
    """The logical axioms: everything after the last declaration, without the closing parenthesis."""
    key = "Declaration(NamedIndividual(:b))"
    body = ontology_text.strip()
    return re.sub(r"\)$", "", body[body.find(key) + len(key):].strip()).strip()


def classify(axioms):
    """(group, form, filler, strict) for an enumerated ontology, or None if it fits no group."""
    m = SHAPE.match(axioms)
    if not m:
        return None
    side, kind, n, role, filler, prop = m.groups()
    n = 1 if kind == "ObjectSomeValuesFrom" else int(n)
    inv = role.startswith("ObjectInverseOf")
    if prop and inv != (prop == "FunctionalObjectProperty"):
        return None
    card = {"ObjectMinCardinality": f"at least {n}", "ObjectExactCardinality": f"exactly {n}",
            "ObjectSomeValuesFrom": "some (ObjectSomeValuesFrom)"}[kind]
    form = (f"{'domain' if side == 'Domain' else 'range'} of owl:topObjectProperty: {card} "
            f"{'r-predecessors' if inv else 'r-successors'} in the filler; "
            f"{prop + '(:r)' if prop else 'no functionality axiom'}")
    strict = "no" if "owl:topObjectProperty" in filler else "yes"
    if n == 2 and prop and filler in G1_FILLERS:
        return "G1", form, filler, strict
    if n == 2 and not prop and inv and G2_FILLER.match(filler):
        return "G2", form, filler, strict
    if n == 1 and prop and filler == ":A":
        return "G3", form, filler, strict
    return None


def records(path):
    rows = collections.defaultdict(dict)
    kinds = {}
    with open(path, encoding="utf-8") as fh:
        for line in fh:
            m = A.match(line)
            if m:
                rows[m.group(3)][m.group(2)] = m.group(4)
            t = TYPE.match(line)
            if t:
                kinds[t.group(2)] = t.group(1)
    for k, v in kinds.items():
        rows[k]["type"] = v
    return rows


def main():
    rec, manifests, out = sys.argv[1:4]
    und = collections.defaultdict(list)
    with open(os.path.join(rec, "undecided.tsv"), encoding="utf-8") as fh:
        for line in fh:
            i, q = line.rstrip("\n").split("\t")[:2]
            und[int(i)].append(q)
    axioms = {}
    with lzma.open(os.path.join(rec, "scope-4-4-4.tsv.xz"), "rt", encoding="utf-8") as fh:
        for line in fh:
            i, _, text = line.partition("\t")
            if int(i) in und:
                axioms[int(i)] = axioms_of(text)
                if len(axioms) == len(und):
                    break
    rows, bad = [], []
    by_axioms = {}
    for i in sorted(und):
        c = classify(axioms[i])
        if c is None:
            bad.append((str(i), axioms[i]))
            continue
        by_axioms[axioms[i]] = str(i)
        rows.append([str(i), "complete tier", "", c[0], c[1], c[2], c[3], ",".join(sorted(und[i], key=QUESTIONS.index))])

    obs = records(os.path.join(manifests, "observations.ofn"))
    gold = {}
    for name in ("gold-coverage.ofn", "gold-counterexample.ofn"):
        gold.update(records(os.path.join(manifests, name)))
    gold_by = collections.defaultdict(list)
    for r in gold.values():
        if "ontologyId" in r:
            gold_by[(r["tier"], r["ontologyId"])].append(r)
    obs_by = collections.defaultdict(list)
    for r in obs.values():
        if "ontologyId" in r:
            obs_by[(r["tier"], r["ontologyId"])].append(r)
    for (tier, oid), rs in sorted(obs_by.items()):
        scored = gold_by.get((tier, oid), [])
        cons = [r for r in rs if r["question"] == "consistent"]
        ent = [r for r in rs if r["question"] != "consistent"]
        if cons and not scored and oid != "c2413":
            picked = cons
        elif ent and scored and len(scored) + len(ent) == 11:
            picked = ent
        else:
            continue
        premise = picked[0]["fsPremiseOntology"].replace('\\"', '"').replace("\\\\", "\\")
        ax = axioms_of(premise)
        qs = ",".join(sorted((SUITE_Q.get(r["question"], r["question"]) for r in picked), key=QUESTIONS.index))
        if tier == "coverage":
            g, form = COVERAGE[oid]
            rows.append([oid, "quick core, coverage tier", "", g, form, "", COVERAGE_STRICT[oid], qs])
        else:
            twin, c = by_axioms.get(ax), classify(ax)
            if twin is None or c is None:
                bad.append((oid, ax))
                continue
            rows.append([oid, "quick core, minimal examples", twin, c[0], c[1], c[2], c[3], qs])
        # a scored test of the same ontology must agree with the expected answers
        for g in scored:
            q = SUITE_Q.get(g["question"], g["question"])
            want = EXPECTED[QUESTIONS.index(q)]
            got = {"ConsistencyTest": "consistent", "InconsistencyTest": "inconsistent",
                   "NegativeEntailmentTest": "not entailed", "PositiveEntailmentTest": "entailed"}[g["type"]]
            if q in ("A_sat", "B_sat"):  # stated in the manifests as X ⊑ ⊥ with the answer reversed
                got = {"not entailed": "satisfiable", "entailed": "unsatisfiable"}[got]
            if got != want:
                bad.append((oid, f"scored test {g['question']}: {got}, expected here {want}"))

    with open(out, "w", encoding="utf-8", newline="\n") as fh:
        fh.write("\t".join(["id", "part", "equals", "group", "form", "filler", "owl2dl_stricter_reading",
                            "undecided_questions"] + QUESTIONS) + "\n")
        for r in rows:
            fh.write("\t".join(r + EXPECTED) + "\n")
    n = collections.Counter(r[3] for r in rows)
    print("ontologies:", len(rows), dict(sorted(n.items())),
          "questions:", sum(len(r[7].split(",")) for r in rows),
          "inside on the stricter reading:", sum(r[6] == "yes" for r in rows))
    for b in bad:
        print("PROBLEM", *b)
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
