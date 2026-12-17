#!/usr/bin/env python3
"""Recounts the numbers of the paper's abstract that the repository's files hold.

Usage: python3 -I tools/recount_abstract.py        (from the repository root)
Reads manifests/ and per-test-results/ only. Prints each number beside the abstract's with MATCH or DIFFER, and
ALL MATCH at the end. Not here: the 266 W3C cases (the W3C test wiki's export), the 2.76 million ontologies (the
dataset record's account), and the 47,905 feature triples (src/enumerator: `cargo run --release --locked --bin scope
-- --covering 3 --count`, and tools/retained.rs for the triples of the scored ontologies).
"""

import collections
import csv
import gzip
import re
import sys

ok = True


def check(label, got, want):
    global ok
    same = got == want
    ok &= same
    print(f"{label:78s} {str(got):30s} {'MATCH' if same else 'DIFFER (abstract: ' + str(want) + ')'}")


def premises(name):
    """test id -> premise text, from a manifest."""
    out = {}
    with open(f"manifests/{name}", encoding="utf-8") as f:
        for line in f:
            g = re.match(r'\s*DataPropertyAssertion\(test:fsPremiseOntology :(\S+) "(.*)"\^\^xsd:string\)\s*$', line)
            if g:
                out[g.group(1)] = g.group(2)
    return out


def ontology(test_id):
    return test_id.split("-")[1]  # ce-w0001-consistent -> w0001, cov-c0001-A_sat -> c0001


def rows(system):
    with gzip.open(f"per-test-results/{system}/results.tsv.gz", "rt", encoding="utf-8", newline="") as f:
        return {r["test_id"]: r for r in csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE)}


def main():
    ce, cov, obs = premises("gold-counterexample.ofn"), premises("gold-coverage.ofn"), premises("observations.ofn")
    check("tests (scored questions in the two scored manifests, gold-*.ofn)", len(ce) + len(cov), 44669)
    scored = {"ce": {ontology(t) for t in ce}, "cov": {ontology(t) for t in cov}}
    seen = {k: scored[k] | {ontology(t) for t in obs if t.startswith(k + "-")} for k in scored}
    check("triple-set tier: ontologies with a test / in the tier (with observations)",
          (len(scored["cov"]), len(seen["cov"])), (3351, 3354))
    check("minimal examples: ontologies with a test / in the tier (with observations)",
          (len(scored["ce"]), len(seen["ce"])), (2484, 2491))
    print(f"{'  triple-set ontologies without a test (observations only)':78s} {sorted(seen['cov'] - scored['cov'])}")

    nr = rows("nrese")
    check("every test carries a proof or a model (evidence_status)",
          sorted(collections.Counter(r["evidence_status"] for r in nr.values()).items()),
          [("model-found", 39898), ("proved", 4771)])
    labels = {lab for r in nr.values() if r["tier"] == "counterexample" for lab in r["class_label"].split(",")}
    check("classes of the minimal tests (class_label, H* and O*)", (len(labels), sorted(labels)),
          (14, ["H1", "H2", "H4", "H5", "O1", "O10", "O11", "O2", "O3", "O4", "O5", "O6", "O8", "O9"]))

    he, op, jf = rows("hermit"), rows("openllet"), rows("jfact")
    shared = [t for t, r in he.items() if r["tier"] == "counterexample" and r["verdict"] == "fail"
              and op[t]["verdict"] == "fail" and jf[t]["verdict"] == "fail"
              and r["reasoner_answer"] == op[t]["reasoner_answer"] == jf[t]["reasoner_answer"]]
    # The paper's 217: the examples both HermiT and Openllet disagreed on with NRESE 0.1.0 at selection, in the same
    # pair of classes (H2 and O2, H1 and O1), on which JFact gives their answer too.
    pair = {r["ontology_id"] for r in nr.values() if r["tier"] == "counterexample" and r["class_label"] in ("H2,O2", "H1,O1")}
    on_pair = [t for t in shared if he[t]["ontology_id"] in pair]
    check("examples in H2 and O2 or H1 and O1 / where the three give the same wrong answer / tests",
          (len(pair), len({he[t]["ontology_id"] for t in on_pair}), len(on_pair)), (217, 217, 218))
    check("  the expected answer of each of those 218 tests rests on a refutation (proved)",
          all(he[t]["evidence_status"] == "proved" for t in on_pair), True)
    check("  every one of the 217 has owl:topObjectProperty in its premise",
          all("owl:topObjectProperty" in p for t, p in ce.items() if ontology(t) in pair), True)
    print(f"{'  all minimal tests with the same wrong answer of the three, any class (counted)':78s} "
          f"{len({he[t]['ontology_id'] for t in shared})} ontologies, {len(shared)} tests, all refuted: "
          f"{all(he[t]['evidence_status'] == 'proved' for t in shared)}, all with owl:topObjectProperty: "
          f"{all('owl:topObjectProperty' in ce[t] for t in shared)}")
    print("ALL MATCH" if ok else "SOMETHING DIFFERS")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
