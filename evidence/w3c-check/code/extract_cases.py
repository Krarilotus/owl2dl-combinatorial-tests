"""Extract the approved OWL 2 DL test cases of the W3C export into one folder per case.

Usage: extract_cases.py ALL_RDF OUT_DIR

A case is DL when it carries test:species DL (266 cases in the export used).
Per case it writes premise.{ofn,rdf}, conclusion.{ofn,rdf}, nonconclusion.{ofn,rdf} where the export has them,
and one row of OUT_DIR/cases.tsv: identifier, types, semantics, syntaxes present.
"""
import os
import re
import sys
import xml.etree.ElementTree as ET

T = "{http://www.w3.org/2007/OWL/testOntology#}"
RDF = "{http://www.w3.org/1999/02/22-rdf-syntax-ns#}"
FIELDS = {
    "fsPremiseOntology": "premise.ofn",
    "rdfXmlPremiseOntology": "premise.rdf",
    "fsConclusionOntology": "conclusion.ofn",
    "rdfXmlConclusionOntology": "conclusion.rdf",
    "fsNonConclusionOntology": "nonconclusion.ofn",
    "rdfXmlNonConclusionOntology": "nonconclusion.rdf",
}
TYPES = ["ConsistencyTest", "InconsistencyTest", "PositiveEntailmentTest", "NegativeEntailmentTest"]


def main(src, out):
    root = ET.parse(src).getroot()
    cases = root.findall(T + "TestCase")
    rows = []
    for c in cases:
        species = {e.get(RDF + "resource").rsplit("#", 1)[1] for e in c.findall(T + "species")}
        if "DL" not in species:
            continue
        ident = c.find(T + "identifier").text.strip()
        types = [e.get(RDF + "resource").rsplit("#", 1)[1] for e in c.findall(RDF + "type")]
        types = [t for t in TYPES if t in types]
        sem = sorted(e.get(RDF + "resource").rsplit("#", 1)[1] for e in c.findall(T + "semantics"))
        status = [e.get(RDF + "resource").rsplit("#", 1)[1] for e in c.findall(T + "status")]
        assert status == ["Approved"], (ident, status)
        key = re.sub(r"[^A-Za-z0-9_.-]", "_", c.get(RDF + "about").rsplit("/", 1)[1])
        d = os.path.join(out, "cases", key)
        assert not os.path.exists(d), key
        os.makedirs(d, exist_ok=True)
        present = []
        for tag, fname in FIELDS.items():
            e = c.find(T + tag)
            if e is not None and e.text:
                with open(os.path.join(d, fname), "w", encoding="utf-8", newline="\n") as f:
                    f.write(e.text)
                present.append(fname)
        rows.append((key, ident, ",".join(types), ",".join(sem), ",".join(present)))
    with open(os.path.join(out, "cases.tsv"), "w", encoding="utf-8", newline="\n") as f:
        f.write("key\tidentifier\ttypes\tsemantics\tfiles\n")
        for r in sorted(rows):
            f.write("\t".join(r) + "\n")
    print("cases", len(cases), "DL", len(rows))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
