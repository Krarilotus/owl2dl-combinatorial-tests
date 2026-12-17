"""Check the RDF/XML conversion step where the W3C gives both syntaxes: compare the axioms of the W3C's own
Functional-Style text with those the OWL API made from the RDF/XML, after writing every name as a full IRI.

Usage: check_conversion.py W3C_CHECK_DIR
Declarations are left out (OWL API adds them); n-ary arguments of symmetric axioms and constructors are sorted;
anonymous individuals are compared by position only (both sides read as `_:`). Prints one line per role compared.
"""
import os
import re
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import w3clib as W  # noqa: E402

T = W.T
SYMMETRIC = {"ObjectIntersectionOf", "ObjectUnionOf", "ObjectOneOf", "DataIntersectionOf", "DataUnionOf",
             "DataOneOf", "EquivalentClasses", "DisjointClasses", "EquivalentObjectProperties",
             "DisjointObjectProperties", "EquivalentDataProperties", "DisjointDataProperties", "SameIndividual",
             "DifferentIndividuals"}


def norm(x):
    if isinstance(x, T.Node):
        args = [norm(a) for a in x.args]
        if x.head in SYMMETRIC:
            args = sorted(args)
        if x.head == "__LIST__":
            args = sorted(args)
        return x.head + "(" + " ".join(args) + ")"
    s = str(x)
    if s.startswith("<_:") or s.startswith("_:"):
        return "_:"
    s = re.sub(r'\^\^<http://www\.w3\.org/2001/XMLSchema#([A-Za-z]+)>', r"^^xsd:\1", s)
    return s


def axioms(path):
    forms, pfx, ax = W.parse(W.read(path))
    ax = W.conclusion_with_premise_prefixes(ax, pfx, pfx)
    return sorted(norm(a) for a in ax if a.head != "Declaration")


def main(root):
    cdir = os.path.join(root, "data", "cases")
    same = diff = 0
    for key in sorted(os.listdir(cdir)):
        for role in ("premise", "conclusion", "nonconclusion"):
            fs = os.path.join(cdir, key, role + ".ofn")
            conv = os.path.join(cdir, key, role + ".rdf.owlapi.ofn")
            if not (os.path.exists(fs) and os.path.exists(conv)):
                continue
            try:
                a, b = axioms(fs), axioms(conv)
            except Exception as e:  # noqa: BLE001 - report and go on
                print(f"{key}\t{role}\terror\t{type(e).__name__}: {str(e)[:100]}")
                diff += 1
                continue
            if a == b:
                same += 1
                print(f"{key}\t{role}\tsame\t{len(a)} axioms")
            else:
                diff += 1
                only_fs = [x for x in a if x not in b]
                only_rdf = [x for x in b if x not in a]
                print(f"{key}\t{role}\tdiffer\tW3C-FS only: {only_fs[:3]} | OWL API only: {only_rdf[:3]}")
    print(f"same {same} differ {diff}")


if __name__ == "__main__":
    main(sys.argv[1])
