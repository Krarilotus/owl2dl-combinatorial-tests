#!/usr/bin/env python3
"""Recounts the paper's numbers on a stricter reading of OWL 2 DL's simplicity restriction: the paper's sections "Complete
Tier and Minimal Examples" (global restrictions) and "Shared Answers Contradicted by Proofs".

Usage: python3 -I tools/recount_legality.py <record>        (from the repository root)
  <record>: the folder of the prover run's dataset record (its scope-4-4-4.tsv.xz and label-check.tsv).

Two readings of the restriction that some properties be simple (OWL 2 Structural Specification, Section 11.2):
- as SROIQ and the OWL API's checker read it (the suite's grammar): the property restricted by a number or self
  restriction, and the properties of five property axioms, must be simple;
- stricter: every object property inside a number or self restriction, its filler included, must be simple.
Both treat owl:topObjectProperty and owl:bottomObjectProperty (and their inverses) as composite, as do the
superproperties of chains and transitive properties; a property is non-simple if a composite property lies below it.
The checker parses functional syntax generically; it is the one the counts were first made with, which was tested
against the grammar's own rules on every axiom of size at most 3.
Counted: the 8,814 ontologies with a disagreement (the record's label-check.tsv, population "disagree"); the
minimal ontologies of group O10 (manifests); the 218 tests of docs/derivations-218.tsv. ALL MATCH at the end.
"""

import collections
import csv
import lzma
import re
import sys
from itertools import product

TOK = re.compile(r'"(?:[^"\\]|\\.)*"(?:\^\^[^\s()]+|@[A-Za-z0-9-]+)?|<[^>]*>|[()]|[^\s()]+')
OPE_UNIVERSE = ['r', 'r-', 's', 's-', 'U', 'U-', 'BR', 'BR-']


def INV(p):
    return p[:-1] if p.endswith('-') else p + '-'


def reach_closure(edges):
    idx = {p: i for i, p in enumerate(OPE_UNIVERSE)}
    n = len(OPE_UNIVERSE)
    M = [[i == j for j in range(n)] for i in range(n)]
    for x, y in edges:
        M[idx[x]][idx[y]] = True
        M[idx[INV(x)]][idx[INV(y)]] = True
    for k in range(n):
        for i in range(n):
            if M[i][k]:
                Mi, Mk = M[i], M[k]
                for j in range(n):
                    if Mk[j]:
                        Mi[j] = True
    return {(OPE_UNIVERSE[i], OPE_UNIVERSE[j]) for i in range(n) for j in range(n) if M[i][j]}


def parse_terms(text):
    toks = TOK.findall(text)
    pos = 0

    def term():
        nonlocal pos
        t = toks[pos]
        pos += 1
        if t == '(':                                  # anonymous group, e.g. HasKey's key lists
            out = ['']
            while toks[pos] != ')':
                out.append(term())
            pos += 1
            return out
        if (pos < len(toks) and toks[pos] == '(' and ':' not in t and not t.startswith('<')
                and not t.startswith('"')):           # a keyword head: Name(
            pos += 1
            out = [t]
            while toks[pos] != ')':
                out.append(term())
            pos += 1
            return out
        return t

    res = []
    while pos < len(toks):
        res.append(term())
    return res


OBJ = {':r': 'r', ':s': 's', 'owl:topObjectProperty': 'U', 'owl:bottomObjectProperty': 'BR'}


class Acc:
    def __init__(self):
        self.shallow, self.deep = set(), set()
        self.edges, self.comp, self.chains = set(), set(), set()
        self.heads = collections.Counter()


def ope(t, A):
    if isinstance(t, list) and t[0] == 'ObjectInverseOf':
        return INV(ope(t[1], A))
    A.heads[t] += 1
    return OBJ[t]


def ce(t, A):
    """Returns the object properties occurring in t; records simple-property demands."""
    if isinstance(t, str):
        return set()
    h = t[0]
    A.heads[h] += 1
    if h in ('ObjectIntersectionOf', 'ObjectUnionOf'):
        p = set()
        for x in t[1:]:
            p |= ce(x, A)
        return p
    if h == 'ObjectComplementOf':
        return ce(t[1], A)
    if h in ('ObjectSomeValuesFrom', 'ObjectAllValuesFrom'):
        return {ope(t[1], A)} | ce(t[2], A)
    if h == 'ObjectHasValue':
        return {ope(t[1], A)}
    if h == 'ObjectHasSelf':
        R = ope(t[1], A)
        A.shallow.add(R)
        A.deep.add(R)
        return {R}
    if h in ('ObjectMinCardinality', 'ObjectMaxCardinality', 'ObjectExactCardinality'):
        R = ope(t[2], A)
        p = {R} | (ce(t[3], A) if len(t) > 3 else set())
        A.shallow.add(R)
        A.deep |= p
        return p
    return set()


CHAR_SIMPLE = {'FunctionalObjectProperty', 'InverseFunctionalObjectProperty',
               'IrreflexiveObjectProperty', 'AsymmetricObjectProperty'}
PROPERTY_AXIOMS = {'SubObjectPropertyOf', 'EquivalentObjectProperties', 'DisjointObjectProperties',
                   'InverseObjectProperties', 'ObjectPropertyDomain', 'ObjectPropertyRange',
                   'ReflexiveObjectProperty', 'SymmetricObjectProperty', 'TransitiveObjectProperty'} | CHAR_SIMPLE


def axiom(t, A):
    h = t[0]
    if h == 'Declaration':
        return
    A.heads[h] += 1
    if h in ('SubClassOf', 'EquivalentClasses', 'DisjointClasses'):
        for x in t[1:]:
            ce(x, A)
    elif h == 'DisjointUnion':
        for x in t[2:]:
            ce(x, A)
    elif h == 'SubObjectPropertyOf':
        sup = ope(t[2], A)
        if isinstance(t[1], list) and t[1][0] == 'ObjectPropertyChain':
            A.heads['ObjectPropertyChain'] += 1
            A.chains.add((tuple(ope(x, A) for x in t[1][1:]), sup))
            A.comp |= {sup, INV(sup)}
        else:
            A.edges.add((ope(t[1], A), sup))
    elif h == 'EquivalentObjectProperties':
        ps = [ope(x, A) for x in t[1:]]
        A.edges |= {(x, y) for x in ps for y in ps if x != y}
    elif h == 'DisjointObjectProperties':
        for x in t[1:]:
            A.shallow.add(ope(x, A))
            A.deep.add(ope(x, A))
    elif h == 'InverseObjectProperties':
        a, b = ope(t[1], A), ope(t[2], A)
        A.edges |= {(a, INV(b)), (INV(b), a)}
    elif h in ('ObjectPropertyDomain', 'ObjectPropertyRange'):
        ope(t[1], A)
        ce(t[2], A)
    elif h in CHAR_SIMPLE:
        R = ope(t[1], A)
        A.shallow.add(R)
        A.deep.add(R)
    elif h == 'ReflexiveObjectProperty':
        ope(t[1], A)
    elif h == 'SymmetricObjectProperty':
        R = ope(t[1], A)
        A.edges.add((R, INV(R)))
    elif h == 'TransitiveObjectProperty':
        R = ope(t[1], A)
        A.comp |= {R, INV(R)}
    elif h in ('DataPropertyDomain', 'HasKey', 'ClassAssertion'):
        ce(t[1], A)
        if h == 'HasKey':
            for x in t[2][1:]:
                ope(x, A)
    elif h in ('ObjectPropertyAssertion', 'NegativeObjectPropertyAssertion'):
        ope(t[1], A)


def regular(chains, reach):
    opts = []
    for mem, o in chains:
        if o == 'U':
            opts.append([frozenset()])
            continue
        cand = [frozenset((x, o) for x in mem)]
        if len(mem) == 2 and mem[0] == mem[1] == o:
            cand.append(frozenset())
        if mem[0] == o:
            cand.append(frozenset((x, o) for x in mem[1:]))
        if mem[-1] == o:
            cand.append(frozenset((x, o) for x in mem[:-1]))
        opts.append(cand)
    for choice in product(*opts):
        rel = set().union(*choice) if choice else set()
        while True:
            new = {(INV(x), y) for x, y in rel}
            new |= {(x, z) for x, y in rel for y2, z in rel if y == y2}
            if new <= rel:
                break
            rel |= new
        if all(x != y and (y, x) not in reach for x, y in rel):
            return True
    return False


def legal(A, deep):
    sreq = A.deep if deep else A.shallow
    if not (sreq or A.chains):
        return True
    reach = reach_closure(A.edges)
    composite = set(A.comp) | {'U', 'BR', 'U-', 'BR-'}
    if any((y, x) in reach for x in sreq for y in composite):
        return False
    return not (A.chains and not regular(A.chains, reach))


def analyse(text):
    terms = parse_terms(text)
    onts = [t for t in terms if isinstance(t, list) and t[0] == 'Ontology']
    body = onts[0][1:] if onts else terms
    if body and isinstance(body[0], str) and body[0].startswith('<'):
        body = body[1:]
    A = Acc()
    for t in body:
        axiom(t, A)
    A.text_axioms = body
    return A


def mentions_u_in_property_axiom(A):
    for t in A.text_axioms:
        if isinstance(t, list) and t[0] in PROPERTY_AXIOMS and 'owl:topObjectProperty' in repr(t):
            return True
    return False


def main():
    record = sys.argv[1]
    ok = True

    def show(what, got, want):
        nonlocal ok
        same = got == want
        ok &= same
        print(f"{what:78s} {str(got):16s} {'MATCH' if same else f'DIFFER (paper: {want})'}")

    disagree = set()
    with open(f"{record}/label-check.tsv", encoding="utf-8") as f:
        for r in csv.DictReader(f, delimiter="\t"):
            if r["population"] == "disagree":
                disagree.add(int(r["scope_index"]))
    shallow = deep = seen = 0
    with lzma.open(f"{record}/scope-4-4-4.tsv.xz", "rt", encoding="utf-8") as f:
        for line in f:
            i, text = line.rstrip("\n").split("\t", 1)
            if int(i) in disagree:
                A = analyse(text)
                seen += 1
                shallow += legal(A, False)
                deep += legal(A, True)
    show("ontologies with a disagreement (label-check.tsv, population disagree) / found", (len(disagree), seen), (8814, 8814))
    show("  OWL 2 DL under the grammar's reading (SROIQ, OWL API)", shallow, 8814)
    show("  OWL 2 DL under the stricter reading", deep, 8649)

    label, premise = {}, {}
    pat = re.compile(r'\s*DataPropertyAssertion\((suite:classLabel|test:fsPremiseOntology) :ce-(w\d+)-\S+ "(.*)"\^\^xsd:string\)\s*$')
    for name in ("gold-counterexample.ofn", "observations.ofn"):
        for line in open(f"manifests/{name}", encoding="utf-8"):
            m = pat.match(line)
            if m:
                d = label if m.group(1) == "suite:classLabel" else premise
                d.setdefault(m.group(2), m.group(3) if d is label else re.sub(r"\\(.)", r"\1", m.group(3)))
    groups = collections.defaultdict(list)
    for o, lab in label.items():
        for g in lab.split(","):
            groups[g].append(legal(analyse(premise[o]), True))
    show("group O10: examples / legal under the stricter reading", (len(groups["O10"]), sum(groups["O10"])), (9, 0))
    show("every other group has an example legal under the stricter reading",
         all(any(v) for g, v in groups.items() if g != "O10"), True)

    # The regularity of the property hierarchy: the enumerator's source states the order (scope.rs, `regular` and
    # `least_order_ok`), and SROIQ's regularity admits U o U below r, as in the released example w2180
    rs = open("src/enumerator/src/scope.rs", encoding="utf-8").read()
    show("scope.rs states the order: fn regular / fn least_order_ok / cites the regularity of KR 2006",
         ("fn regular(" in rs, "fn least_order_ok(" in rs, "Horrocks, Kutz and Sattler's regularity (KR 2006)" in rs),
         (True, True, True))
    w = analyse(premise["w2180"])
    show("w2180: its chain / admitted by the regularity check / OWL 2 DL under both readings",
         (sorted(w.chains), legal(w, False), legal(w, True)), ([(("U", "U"), "r")], True, True))

    with open("docs/derivations-218.tsv", encoding="utf-8") as f:
        tests = list(csv.DictReader(f, delimiter="\t"))
    ana = {t["test_id"]: analyse(t["logical_axioms"]) for t in tests}

    def count(keep):
        kept = [t for t in tests if keep(ana[t["test_id"]])]
        return len(kept), len({t["ontology_id"] for t in kept})

    show("the 218 tests / their examples", count(lambda A: True), (218, 217))
    show("  with a key / without (examples)",
         (len({t["ontology_id"] for t in tests if ana[t["test_id"]].heads["HasKey"]}),
          len({t["ontology_id"] for t in tests if not ana[t["test_id"]].heads["HasKey"]})), (189, 28))
    show("  legal under the stricter reading: tests / examples", count(lambda A: legal(A, True)), (212, 211))
    with open("evidence/e-prover/selection/questions_218.tsv", encoding="utf-8") as f:
        marked = {r["test_id"]: (r["R2"] == "ok", r["R2_deep"] == "ok") for r in csv.DictReader(f, delimiter="\t")}
    show("  the same per test as evidence/e-prover/selection/questions_218.tsv (R2, R2_deep)",
         marked == {t: (legal(A, False), legal(A, True)) for t, A in ana.items()}, True)
    show("  that, and without a property chain: tests / examples",
         count(lambda A: legal(A, True) and not A.heads["ObjectPropertyChain"]), (191, 190))
    u_prop = {t["ontology_id"] for t in tests if mentions_u_in_property_axiom(ana[t["test_id"]])}
    show("  examples mentioning U in a property axiom", len(u_prop), 58)
    show("  without those: tests / examples", count(lambda A: not mentions_u_in_property_axiom(A)), (160, 159))
    print("ALL MATCH" if ok else "SOMETHING DIFFERS")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
