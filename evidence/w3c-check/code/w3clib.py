"""Shared code for the W3C check: input choice, the fragment gate, and the entailment reduction.

The suite's translator (the repository's src/translator/owl_to_tptp.py, unchanged since v1.0.0, SHA-256
50374b70...1202; the run used a byte-identical copy) is imported unchanged. Nothing here changes how it translates an axiom.
Two steps of our own surround it and are named in the report:
  1. the fragment gate, which refuses inputs the translator would accept but not translate faithfully
     (it reads any unknown datatype as an uninterpreted predicate, and any `_:x` as a named constant);
  2. the reduction of an entailment question to a consistency question, O |= alpha iff O + not-alpha is
     inconsistent, with fresh named individuals as witnesses (never used when the premise has a key).
"""
from __future__ import annotations

import os
import re
import sys

sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "..", "..", "src", "translator"))  # the repository's, as released
import owl_to_tptp as T  # noqa: E402

STD = {
    "owl": "http://www.w3.org/2002/07/owl#",
    "rdf": "http://www.w3.org/1999/02/22-rdf-syntax-ns#",
    "rdfs": "http://www.w3.org/2000/01/rdf-schema#",
    "xsd": "http://www.w3.org/2001/XMLSchema#",
}
BUILTIN_DT = {"rdfs:Literal", "xsd:integer", "xsd:string"}


class OutOfReach(Exception):
    """The case uses a construct outside what the translator renders faithfully. args[0] is a short reason."""


def pick(case_dir: str, role: str):
    """The W3C's own Functional-Style text where the export has it, else the OWL API conversion of its RDF/XML."""
    fs = os.path.join(case_dir, role + ".ofn")
    if os.path.exists(fs):
        return fs, "w3c-fs"
    conv = os.path.join(case_dir, role + ".rdf.owlapi.ofn")
    if os.path.exists(conv):
        return conv, "owlapi"
    if os.path.exists(os.path.join(case_dir, role + ".rdf")):
        return None, "unconverted"
    return None, "absent"


def read(path):
    with open(path, encoding="utf-8") as f:
        return f.read()


def strip_comments(text: str) -> str:
    # OWL API writes '#' comment lines; FSS has no comments inside IRIs on those lines.
    return "\n".join(l for l in text.splitlines() if not l.lstrip().startswith("#"))


def prefixes(forms):
    out = {}
    for f in forms:
        if isinstance(f, T.Node) and f.head == "Prefix":
            for a in f.args:
                if isinstance(a, tuple):
                    out[a[0]] = a[1][1:-1]
    return out


def walk_atoms(x):
    if isinstance(x, T.Node):
        for a in x.args:
            yield from walk_atoms(a)
    elif isinstance(x, str):
        yield x


def expand(atom: str, pfx) -> str | None:
    if atom.startswith("<") and atom.endswith(">"):
        return atom[1:-1]
    m = re.fullmatch(r"([A-Za-z0-9_.-]*):([A-Za-z0-9_.-]*)", atom)
    if m:
        if m.group(1) == "_":
            return "_:" + m.group(2)
        base = pfx.get(m.group(1) + ":")
        if base is None:
            raise OutOfReach("undeclared prefix " + m.group(1))
        return base + m.group(2)
    return None


def parse(text: str):
    forms = T.Parser(T.tokenize(strip_comments(text))).parse_all()
    return forms, prefixes(forms), T.parse_owl_axioms(strip_comments(text))


def has_anon(axioms) -> bool:
    return any(a.startswith("<_:") or a.startswith("_:") for ax in axioms for a in walk_atoms(ax))


def gate(forms, pfx, axioms, symmap, anon_ok=False):
    """Raise OutOfReach for a construct the translator would take but not render faithfully.

    symmap collects TPTP symbol -> full IRI over premise and conclusion; a symbol for two IRIs is a collision.
    anon_ok: the caller has checked that anonymous individuals occur only in the premise and no key is present,
    where the translator's reading of `_:x` as a constant is a Skolem constant for the existential the Direct
    Semantics gives it (OWL 2 Direct Semantics, Section 2.3), so satisfiability is unchanged."""
    for ax in axioms:
        for a in walk_atoms(ax):
            if a.startswith('"'):
                continue
            iri = expand(a, pfx)
            if iri is None:
                continue
            if iri.startswith("_:"):
                if not anon_ok:
                    raise OutOfReach("anonymous individual")
                continue
            for p, base in STD.items():
                if iri.startswith(base) and T.norm_entity(a) != p + ":" + iri[len(base):]:
                    raise OutOfReach("standard vocabulary under a non-standard prefix")
            sym = T.sanitize_id(a)
            if symmap.setdefault(sym, iri) != iri:
                raise OutOfReach("two IRIs map to one TPTP symbol")
    defined = {T.norm_entity(ax.args[0]) for ax in axioms if ax.head == "DatatypeDefinition"}
    for ax in axioms:
        for dt in datatypes_used(ax):
            if dt not in BUILTIN_DT and dt not in defined:
                raise OutOfReach("datatype " + dt)


DR_HEADS = ("DataSomeValuesFrom", "DataAllValuesFrom", "DataMinCardinality", "DataMaxCardinality",
            "DataExactCardinality", "DataPropertyRange", "DatatypeDefinition")


def datatypes_used(x, in_dr=False):
    """Datatype names in data-range positions (and Declaration(Datatype(..)))."""
    if not isinstance(x, T.Node):
        return
    h = x.head
    if h == "Declaration" and isinstance(x.args[0], T.Node) and x.args[0].head == "Datatype":
        yield T.norm_entity(x.args[0].args[0])
        return
    if h == "DatatypeRestriction":
        yield T.norm_entity(x.args[0])
        return
    if h in ("DataIntersectionOf", "DataUnionOf", "DataComplementOf"):
        for a in x.args:
            if isinstance(a, T.Node):
                yield from datatypes_used(a, True)
            else:
                yield T.norm_entity(a)
        return
    if h == "DataOneOf":
        return
    if h in DR_HEADS:
        # data range position: last argument for the restrictions and range axioms
        idx = {"DataSomeValuesFrom": 1, "DataAllValuesFrom": 1, "DataPropertyRange": 1,
               "DatatypeDefinition": 1}.get(h)
        if idx is None:  # cardinalities: (n, dp, [dr])
            idx = 2 if len(x.args) >= 3 else None
        for i, a in enumerate(x.args):
            if i == idx and not isinstance(a, T.Node):
                yield T.norm_entity(a)
            elif isinstance(a, T.Node):
                yield from datatypes_used(a)
        return
    for a in x.args:
        if isinstance(a, T.Node):
            yield from datatypes_used(a)


# ---------------------------------------------------------------- entailment reduction

def N(head, *args):
    return T.Node(head, list(args))


class Fresh:
    def __init__(self):
        self.k = 0

    def __call__(self):
        self.k += 1
        return f"<urn:w3c-check:witness{self.k}>"


def negations(ax, fresh):
    """For one conclusion axiom alpha, the axioms whose addition is inconsistent iff alpha is entailed.

    Returns None for a declaration (no semantic condition) and raises OutOfReach for a form we do not reduce."""
    h, a = ax.head, ax.args
    if h == "Declaration":
        return None
    if h == "SubClassOf":
        n = fresh()
        return [[N("ClassAssertion", N("ObjectIntersectionOf", a[0], N("ObjectComplementOf", a[1])), n)]]
    if h == "EquivalentClasses":
        out = []
        for i in range(len(a)):
            for j in range(len(a)):
                if i != j:
                    out += negations(N("SubClassOf", a[i], a[j]), fresh)
        return out
    if h == "DisjointClasses":
        out = []
        for i in range(len(a)):
            for j in range(i + 1, len(a)):
                n = fresh()
                out.append([N("ClassAssertion", N("ObjectIntersectionOf", a[i], a[j]), n)])
        return out
    if h == "ClassAssertion":
        return [[N("ClassAssertion", N("ObjectComplementOf", a[0]), a[1])]]
    if h == "ObjectPropertyAssertion":
        return [[N("NegativeObjectPropertyAssertion", *a)]]
    if h == "NegativeObjectPropertyAssertion":
        return [[N("ObjectPropertyAssertion", *a)]]
    if h == "DataPropertyAssertion":
        return [[N("NegativeDataPropertyAssertion", *a)]]
    if h == "NegativeDataPropertyAssertion":
        return [[N("DataPropertyAssertion", *a)]]
    if h == "SameIndividual":
        return [[N("DifferentIndividuals", a[i], a[i + 1])] for i in range(len(a) - 1)]
    if h == "DifferentIndividuals":
        return [[N("SameIndividual", a[i], a[j])] for i in range(len(a)) for j in range(i + 1, len(a))]
    if h == "SubObjectPropertyOf":
        if isinstance(a[0], T.Node) and a[0].head == "ObjectPropertyChain":
            xs = [fresh() for _ in range(len(a[0].args) + 1)]
            pos = [N("ObjectPropertyAssertion", p, xs[k], xs[k + 1]) for k, p in enumerate(a[0].args)]
            return [pos + [N("NegativeObjectPropertyAssertion", a[1], xs[0], xs[-1])]]
        x, y = fresh(), fresh()
        return [[N("ObjectPropertyAssertion", a[0], x, y), N("NegativeObjectPropertyAssertion", a[1], x, y)]]
    if h == "EquivalentObjectProperties":
        out = []
        for i in range(len(a)):
            for j in range(len(a)):
                if i != j:
                    out += negations(N("SubObjectPropertyOf", a[i], a[j]), fresh)
        return out
    if h == "InverseObjectProperties":
        return (negations(N("SubObjectPropertyOf", a[0], N("ObjectInverseOf", a[1])), fresh)
                + negations(N("SubObjectPropertyOf", N("ObjectInverseOf", a[1]), a[0]), fresh))
    if h == "TransitiveObjectProperty":
        x, y, z = fresh(), fresh(), fresh()
        return [[N("ObjectPropertyAssertion", a[0], x, y), N("ObjectPropertyAssertion", a[0], y, z),
                 N("NegativeObjectPropertyAssertion", a[0], x, z)]]
    if h == "SymmetricObjectProperty":
        x, y = fresh(), fresh()
        return [[N("ObjectPropertyAssertion", a[0], x, y), N("NegativeObjectPropertyAssertion", a[0], y, x)]]
    if h == "FunctionalObjectProperty":
        x, y, z = fresh(), fresh(), fresh()
        return [[N("ObjectPropertyAssertion", a[0], x, y), N("ObjectPropertyAssertion", a[0], x, z),
                 N("DifferentIndividuals", y, z)]]
    if h == "InverseFunctionalObjectProperty":
        x, y, z = fresh(), fresh(), fresh()
        return [[N("ObjectPropertyAssertion", a[0], y, x), N("ObjectPropertyAssertion", a[0], z, x),
                 N("DifferentIndividuals", y, z)]]
    if h == "ObjectPropertyDomain":
        return negations(N("SubClassOf", N("ObjectSomeValuesFrom", a[0], "owl:Thing"), a[1]), fresh)
    if h == "ObjectPropertyRange":
        x, y = fresh(), fresh()
        return [[N("ObjectPropertyAssertion", a[0], x, y), N("ClassAssertion", N("ObjectComplementOf", a[1]), y)]]
    raise OutOfReach("conclusion form " + h)


def render(x) -> str:
    if isinstance(x, T.Node):
        head = "" if x.head == "__LIST__" else x.head  # HasKey's property lists are bare parentheses
        return head + "(" + " ".join(render(a) for a in x.args) + ")"
    return x


def conclusion_with_premise_prefixes(conc_axioms, conc_pfx, prem_pfx):
    """Rewrite an ontology's prefixed names as full IRIs (standard vocabularies keep their usual prefix), so that
    premise and conclusion prefixes cannot clash. Used for premises and conclusions alike."""
    def rw(x):
        if isinstance(x, T.Node):
            return T.Node(x.head, [rw(a) for a in x.args])
        if isinstance(x, str) and not x.startswith('"') and not re.fullmatch(r"[0-9]+", x):
            iri = expand(x, conc_pfx)
            if iri is None:
                return x
            for p, base in STD.items():
                if iri.startswith(base):
                    return p + ":" + iri[len(base):]
            return "<" + iri + ">"
        return x
    return [rw(a) for a in conc_axioms]


SUITE_NS = "http://example.org/scope#"


def doc(axioms) -> str:
    """A Functional-Style document; the suite's names are written `:A` as the suite and its evaluator write them."""
    lines = [f"Prefix(:=<{SUITE_NS}>)"] + [f"Prefix({p}:=<{b}>)" for p, b in STD.items()]
    lines.append("Ontology(<urn:w3c-check:problem>")
    lines += [re.sub(r"<" + re.escape(SUITE_NS) + r"([A-Za-z]+)>", r":\1", render(a)) for a in axioms]
    lines.append(")")
    return "\n".join(lines) + "\n"
