#!/usr/bin/env python3
"""Recounts the paper's groups table (the groups H1 to O11 of the minimal examples; section "Disagreement
Groups") by classifying every minimal ontology again, and checks the class label the manifests give it.

Usage: python3 -I tools/groups/recount_groups.py        (from the repository root)

How a minimal ontology gets its groups (the same three steps that labelled the suite):
1. `discrepancies.py` (the classifier as it ran, unchanged): for each of HermiT and Openllet whose decided answer
   code differs from NRESE 0.1.0's, `cause()` names a class from the codes and the axioms (for example "openllet: key
   over U"). The codes are the ones that made the ontology a minimal example: `witness-answers.tsv`, one line per
   ontology, `ours=` NRESE 0.1.0, `hermit=`, `openllet=` (an `i` for inconsistent, or `c` and ten bits for the ten
   other questions; a reference that did not decide is left out).
2. `refine.py` (unchanged): the lines the classifier left as "openllet: other" get a located group (NF, G2, G5, G6,
   G7) from syntactic patterns of the premise.
3. The names become the paper's groups by the table `GROUP` below. A line that no name fits becomes O5 if the
   premise uses ObjectHasSelf, else O3: the rule of the mapping that labelled the suite (the paper does not state it).
The premise is the manifests' `test:fsPremiseOntology` of the ontology's tests (gold-counterexample.ofn and, for the
seven minimal ontologies without a scored test, observations.ofn). Prints each group's count beside the paper's groups table, the
memberships in all, and whether every recomputed label equals the manifests'; ALL MATCH at the end.
"""

import collections
import pathlib
import re
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import discrepancies  # noqa: E402
import refine  # noqa: E402

GROUP = {
    "hermit: automaton of a property below an inverse": "H1",
    "hermit: key over U (U not axiomatised)": "H2",
    "hermit: realisation, a type read through a nondeterministic merge": "H4",
    "hermit: realisation, an instance pushed up after the check": "H5",
    "openllet: U not universal": "O1",
    "openllet: key over U": "O2",
    "openllet: ≥ 0 r.⊥ simplified to ⊥": "O3",
    "openllet: ≥ n r.{a} (inequality on a merged node)": "O4",
    "openllet: NF, a nominal only inside a cardinality": "O4",
    "openllet: a self-loop not seen through the inverse": "O5",
    "openllet: a property below ⊥D not empty": "O6",
    "openllet: G2, ¬Self(p) on a p-loop": "O8",
    "openllet: G5, an integer data nominal under a max cardinality (mechanism not located)": "O9",
    "openllet: G6, ⊥R in a cardinality with an inverse (not located)": "O10",
    "openllet: G7, a property chain into an empty property (not located)": "O11",
}
TABLE5 = {"H1": 60, "H2": 201, "H4": 21, "H5": 1, "O1": 996, "O2": 424, "O3": 392, "O4": 227, "O5": 126,
          "O6": 178, "O8": 47, "O9": 8, "O10": 9, "O11": 18}
EXAMPLE = {"H1": "w1267", "H2": "w0054", "H4": "w0132", "H5": "w0001", "O1": "w0005", "O2": "w0072", "O3": "w0002",
           "O4": "w0011", "O5": "w0061", "O6": "w0310", "O8": "w0023", "O9": "w1200", "O10": "w1362", "O11": "w1729"}
RESIDUE = collections.Counter()  # lines that no name of GROUP fits, by the group the residue rule gives them
PREM = re.compile(r'\s*DataPropertyAssertion\(test:fsPremiseOntology :ce-(w\d+)-\S+ "(.*)"\^\^xsd:string\)\s*$')
LABEL = re.compile(r'\s*DataPropertyAssertion\(suite:classLabel :ce-(w\d+)-\S+ "(.*)"\^\^xsd:string\)\s*$')


def groups(answers, premise):
    codes = dict(x.split("=", 1) for x in answers.split())
    ours = codes.pop("ours")
    refs = {k: v for k, v in codes.items() if discrepancies.decided(v)}
    text = " ".join(discrepancies.axioms_of(premise)[3])
    out = []
    for name in discrepancies.cause(ours, refs, text):
        if name == refine.OTHER:
            name = refine.refined(refine.facts(premise)["groups"])
        g = GROUP.get(name)
        if g is None:
            g = "O5" if "ObjectHasSelf" in text else "O3"
            RESIDUE[g] += 1
        if g not in out:
            out.append(g)
    return out


def main():
    prem, label = {}, {}
    for name in ("gold-counterexample.ofn", "observations.ofn"):
        for line in open(f"manifests/{name}", encoding="utf-8"):
            m = PREM.match(line)
            if m:
                prem.setdefault(m.group(1), re.sub(r"\\(.)", r"\1", m.group(2)))
            m = LABEL.match(line)
            if m:
                label.setdefault(m.group(1), m.group(2))
    answers = {}
    for line in open(HERE / "witness-answers.tsv", encoding="utf-8"):
        o, a = line.rstrip("\n").split("\t")
        if o != "ontology_id":
            answers[o] = a
    ok = sorted(answers) == sorted(prem)
    print(f"{'minimal ontologies: in the manifests / with answers':58s} {len(prem):,} / {len(answers):,}"
          f"   {'MATCH' if ok and len(prem) == 2491 else 'DIFFER (paper: 2,491)'}")
    ok &= len(prem) == 2491
    count, differ, got = collections.Counter(), [], {}
    for o in sorted(prem):
        g = groups(answers[o], prem[o])
        got[o] = g
        count.update(g)
        if set(g) != set(label[o].split(",")):
            differ.append(o)
    shown = [o for g, o in EXAMPLE.items() if g not in got[o]]
    ok &= not shown
    print(f"{'the example the groups table shows for each group is in that group (w1362 for O10, ...)':58s} "
          f"{len(EXAMPLE) - len(shown)} of {len(EXAMPLE)}   {'MATCH' if not shown else 'DIFFER: ' + ', '.join(shown)}")
    for g, want in TABLE5.items():
        same = count[g] == want
        ok &= same
        print(f"  {g:4s} {count[g]:>6,}   {'MATCH' if same else f'DIFFER (groups table: {want:,})'}")
    print(f"{'  of them by the residue rule (no name fits): O3 / O5':58s} {RESIDUE['O3']} / {RESIDUE['O5']}")
    print("  (residue rule: a line no classifier name fits goes to O5 if the premise uses ObjectHasSelf, else to O3;")
    print("   there is no H3 or O7: those names belong to disagreements found beyond the enumeration bounds)")
    extra = sorted(set(count) - set(TABLE5))
    total = sum(count.values())
    ok &= not extra and total == 2708
    print(f"{'memberships in all':58s} {total:,}   {'MATCH' if total == 2708 else 'DIFFER (groups table: 2,708)'}"
          + (f"   groups not in the groups table: {extra}" if extra else ""))
    ok &= not differ
    print(f"{'ontologies whose recomputed groups differ from the manifests label':58s} {len(differ)}"
          f"   {'MATCH' if not differ else 'DIFFER, e.g. ' + ', '.join(differ[:5])}")
    print("ALL MATCH" if ok else "SOMETHING DIFFERS")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
