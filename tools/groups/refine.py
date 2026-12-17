"""Refine the frozen classifier's 'openllet: other' into the located groups (second step;
discrepancies.py stays as it is).

usage: refine.py LABELS DOCS OUT

LABELS  index<TAB>label, as `discrepancies.py classify` writes them (a case may have two
        lines, one per reference).
DOCS    index<TAB>document (OWL functional syntax, one ontology per line).
OUT     written: index<TAB>refined label, one line per line of LABELS, in its order.

Only lines labelled 'openllet: other' change. Every other label is copied. For the lines
labelled with O4 ('openllet: ≥ n r.{a} ...') the label is kept too; the summary on stdout
says how many of them the NF pattern matches.

Patterns (each a syntactic class; a pattern is evidence of the class, not of its mechanism):

  NF  An object nominal (ObjectOneOf, or ObjectHasValue's individual) occurs inside the
      filler of an Object{Min,Max,Exact}Cardinality, at any depth, and no object nominal
      occurs where Openllet's DLExpressivityChecker would visit it. Visited: every
      position outside a cardinality filler, except a nominal that nominal or hasValue
      absorption removes from the TBox: the whole sub-class side of SubClassOf, or the one
      nominal operand of a DisjointClasses with exactly one such operand.
  G2  ObjectHasSelf(p) occurs in a negative position (so Openllet adds ¬Self(p)): the
      sub-class side, an operand of EquivalentClasses, DisjointClasses or DisjointUnion,
      under ObjectComplementOf, or inside a max/exact cardinality filler (the choose rule
      adds ¬C); and p has a loop given directly: ReflexiveObjectProperty(p) or
      ObjectPropertyAssertion(p x x); and p is in no axiom that relates it to another
      property (inverse, equivalent, sub-property, symmetric, chain), nor under
      ObjectInverseOf.
  G5  Data{Max,Exact}Cardinality(n d DataOneOf(.. L ..)) and DataPropertyAssertion(d x L),
      with L the same xsd:integer literal, spelled the same.
  G6  An object cardinality whose filler mentions owl:bottomObjectProperty, and
      ObjectInverseOf somewhere in the document.
  G7  SubObjectPropertyOf(ObjectPropertyChain(..), q) where q (or q's inverse) is declared
      empty: owl:bottomObjectProperty, or below, equivalent to or inverse of an empty
      property (to a fixpoint); and an ObjectPropertyAssertion on a member of the chain.

A line that matches exactly one pattern gets its label; one that matches several gets
'openllet: other (several: ...)'; one that matches none stays 'openllet: other'.
"""
import collections
import re
import sys

OTHER = "openllet: other"
O4 = "openllet: ≥ n r.{a} (inequality on a merged node)"
LABEL = {
    "NF": "openllet: NF, a nominal only inside a cardinality",
    "G2": "openllet: G2, ¬Self(p) on a p-loop",
    "G5": "openllet: G5, an integer data nominal under a max cardinality (mechanism not located)",
    "G6": "openllet: G6, ⊥R in a cardinality with an inverse (not located)",
    "G7": "openllet: G7, a property chain into an empty property (not located)",
}
CARD = {"ObjectMinCardinality", "ObjectMaxCardinality", "ObjectExactCardinality"}
LINKING = {"InverseObjectProperties", "EquivalentObjectProperties", "SubObjectPropertyOf",
           "SymmetricObjectProperty", "ObjectPropertyChain"}
TOKEN = re.compile(r'\s*(?:("(?:[^"\\]|\\.)*"(?:\^\^[\w:]+|@[\w-]+)?)|(<[^>]*>)|([()])|([^\s()"<]+))')


def parse(text):
    """The S-expression of a functional-syntax text: a list of nodes; a node is an atom (str)
    or a pair (head, [nodes])."""
    stack, out, pos = [], [], 0
    cur, head = out, None
    while pos < len(text):
        m = TOKEN.match(text, pos)
        if not m or m.end() == pos:
            break
        pos = m.end()
        lit, iri, paren, word = m.groups()
        if paren == "(":
            stack.append(cur)
            node = (cur.pop() if cur and isinstance(cur[-1], str) else "", [])
            cur.append(node)
            cur = node[1]
        elif paren == ")":
            cur = stack.pop()
        elif lit or iri or word:
            cur.append(lit or iri or word)
    return out


def axioms(document):
    ontology = next(n for n in parse(document) if isinstance(n, tuple) and n[0] == "Ontology")
    return [n for n in ontology[1] if isinstance(n, tuple) and n[0] != "Declaration"]


def is_nominal(n):
    return isinstance(n, tuple) and n[0] in ("ObjectOneOf", "ObjectHasValue")


def walk(node, polarity, in_card, visit):
    """Calls visit(node, polarity, in_card) on every class expression below NODE.
    polarity: '+', '-' or '±'."""
    if not isinstance(node, tuple):
        return
    visit(node, polarity, in_card)
    head, args = node
    flip = {"+": "-", "-": "+", "±": "±"}
    if head == "ObjectComplementOf":
        walk(args[0], flip[polarity], in_card, visit)
    elif head in ("ObjectIntersectionOf", "ObjectUnionOf"):
        for a in args:
            walk(a, polarity, in_card, visit)
    elif head in ("ObjectSomeValuesFrom", "ObjectAllValuesFrom"):
        walk(args[1], polarity, in_card, visit)
    elif head in CARD and len(args) == 3:
        both = head != "ObjectMinCardinality" or polarity != "+"
        walk(args[2], "±" if both else polarity, True, visit)


def class_positions(ax):
    """The class expressions of an axiom with their polarity and whether nominal absorption
    removes them (a whole nominal on the sub-class side)."""
    head, args = ax
    if head == "SubClassOf":
        return [(args[0], "-", is_nominal(args[0])), (args[1], "+", False)]
    if head == "EquivalentClasses":
        return [(a, "±", False) for a in args]
    if head == "DisjointClasses":
        noms = [a for a in args if is_nominal(a)]
        return [(a, "-", len(noms) == 1 and a is noms[0]) for a in args]
    if head == "DisjointUnion":
        return [(a, "±", False) for a in args]
    if head == "ClassAssertion":
        return [(args[0], "+", False)]
    if head in ("ObjectPropertyDomain", "ObjectPropertyRange", "DataPropertyDomain"):
        return [(args[1], "+", False)]
    return []


def mentions(node, atom):
    if isinstance(node, str):
        return node == atom
    return any(mentions(a, atom) for a in node[1])


def facts(document):
    """The pattern facts of one document."""
    axs = axioms(document)
    f = {"nom_in_card": False, "nom_nested": False, "nom_visible": False, "absorbed": False,
         "neg_self": set(), "card_botR": False}

    for ax in axs:
        for expr, pol, absorbed in class_positions(ax):
            if absorbed:  # the nominal leaves the TBox; the axiom's rest becomes its type
                f["absorbed"] = True
                continue

            def visit(n, p, c):
                if is_nominal(n):
                    if c:
                        f["nom_in_card"] = True
                    else:
                        f["nom_visible"] = True
                if n[0] in CARD and len(n[1]) == 3 and is_nominal(n[1][2]) is False and _has_nominal(n[1][2]):
                    f["nom_nested"] = True
                if n[0] == "ObjectHasSelf" and p in "-±" and isinstance(n[1][0], str):
                    f["neg_self"].add(n[1][0])
                if n[0] in CARD and len(n[1]) == 3 and mentions(n[1][2], "owl:bottomObjectProperty"):
                    f["card_botR"] = True
            walk(expr, pol, False, visit)

    loops, linked = set(), set()
    has_inverse = any(_has_head(ax, "ObjectInverseOf") for ax in axs)
    for head, args in axs:
        if head == "ReflexiveObjectProperty" and isinstance(args[0], str):
            loops.add(args[0])
        if head == "ObjectPropertyAssertion" and len(args) == 3 and args[1] == args[2]:
            loops.add(args[0])
        if head in LINKING or _has_head((head, args), "ObjectPropertyChain"):
            linked |= {a for a in _atoms((head, args))}
        for n in _nodes((head, args)):
            if n[0] == "ObjectInverseOf":
                linked |= set(_atoms(n))
    f["g2"] = sorted(p for p in f["neg_self"] if p in loops and p not in linked)

    data_card, data_assert = set(), set()
    for ax in axs:
        for n in _nodes(ax):
            if n[0] in ("DataMaxCardinality", "DataExactCardinality") and len(n[1]) == 3 \
                    and isinstance(n[1][2], tuple) and n[1][2][0] == "DataOneOf":
                data_card |= {(n[1][1], lit) for lit in n[1][2][1] if isinstance(lit, str)}
        if ax[0] == "DataPropertyAssertion" and len(ax[1]) == 3:
            data_assert.add((ax[1][0], ax[1][2]))
    f["g5"] = sorted(dl for dl in data_card & data_assert if dl[1].endswith("^^xsd:integer"))
    f["inverse"] = has_inverse

    groups = []
    if f["nom_in_card"] and not f["nom_visible"]:
        groups.append("NF")
    if f["g2"]:
        groups.append("G2")
    if f["g5"]:
        groups.append("G5")
    if f["card_botR"] and has_inverse:
        groups.append("G6")
    f["g7"] = chain_into_empty(axs)
    if f["g7"]:
        groups.append("G7")
    f["groups"] = groups
    return f


def _prop(p):
    """The named property of an object property expression (p or ObjectInverseOf(p))."""
    if isinstance(p, str):
        return p
    if isinstance(p, tuple) and p[0] == "ObjectInverseOf" and isinstance(p[1][0], str):
        return p[1][0]
    return None


def chain_into_empty(axs, need_assertion=True):
    """The chains (as member names) whose super-property is declared empty: owl:bottomObjectProperty,
    or a property below, equivalent to or inverse of one that is (to a fixpoint; emptiness holds
    for a property and its inverse alike), with an ObjectPropertyAssertion on a chain member."""
    empty = {"owl:bottomObjectProperty"}
    changed = True
    while changed:
        changed = False
        for head, args in axs:
            props = []
            if head == "SubObjectPropertyOf" and len(args) == 2 and _prop(args[1]) in empty:
                props = [_prop(args[0])]
            elif head in ("EquivalentObjectProperties", "InverseObjectProperties") \
                    and any(_prop(a) in empty for a in args):
                props = [_prop(a) for a in args]
            for p in props:
                if p and p not in empty:
                    empty.add(p)
                    changed = True
    asserted = {_prop(args[0]) for head, args in axs if head == "ObjectPropertyAssertion" and args}
    found = []
    for head, args in axs:
        if head == "SubObjectPropertyOf" and len(args) == 2 and isinstance(args[0], tuple) \
                and args[0][0] == "ObjectPropertyChain" and _prop(args[1]) in empty:
            members = [_prop(m) for m in args[0][1]]
            if asserted & set(members) or not need_assertion:
                found.append(members)
    return found


def _nodes(node):
    if isinstance(node, tuple):
        yield node
        for a in node[1]:
            yield from _nodes(a)


def _atoms(node):
    if isinstance(node, str):
        yield node
    else:
        for a in node[1]:
            yield from _atoms(a)


def _has_head(node, head):
    return any(n[0] == head for n in _nodes(node))


def _has_nominal(node):
    return any(is_nominal(n) for n in _nodes(node))


def refined(groups):
    if len(groups) == 1:
        return LABEL[groups[0]]
    if groups:
        return f"{OTHER} (several: {'+'.join(groups)})"
    return OTHER


def main(labels_path, docs_path, out_path):
    sys.stdout.reconfigure(encoding="utf-8")
    lines = [l.rstrip("\n").split("\t") for l in open(labels_path, encoding="utf-8") if l.strip()]
    wanted = {i for i, lab in lines if lab in (OTHER, O4)}
    recorded = {i for i, lab in lines if lab.startswith("openllet:") and lab not in (OTHER, O4)}
    docs = {}
    for l in open(docs_path, encoding="utf-8"):
        i, _, d = l.partition("\t")
        if i in wanted or i in recorded:
            docs[i] = d.strip()
    missing = wanted - docs.keys()
    if missing:
        sys.exit(f"no document for {len(missing)} labelled cases, e.g. {sorted(missing)[:5]}")
    cache = {i: facts(docs[i]) for i in wanted}

    counts, o4, listed = collections.Counter(), collections.Counter(), {}
    notes = collections.Counter({k: 0 for k in (
        "NF: nominal nested below the filler", "NF: relies on the absorption exemption",
        "⊥R in a cardinality, no inverse (not G6)",
        "nominal in a cardinality, but also visible (not NF, not G6)",
        "negative Self, but no direct loop or a linked property (not G2)",
        "chain into an empty property, no assertion on a member (not G7)")})
    g7_elsewhere = collections.Counter()
    with open(out_path, "w", encoding="utf-8", newline="\n") as out:
        for i, lab in lines:
            new = lab
            if lab == OTHER:
                f = cache[i]
                new = refined(f["groups"])
                if "NF" in f["groups"]:
                    notes["NF: nominal nested below the filler"] += f["nom_nested"]
                    notes["NF: relies on the absorption exemption"] += f["absorbed"]
                if f["card_botR"] and not f["inverse"]:
                    notes["⊥R in a cardinality, no inverse (not G6)"] += 1
                if f["nom_in_card"] and f["nom_visible"] and "G6" not in f["groups"]:
                    notes["nominal in a cardinality, but also visible (not NF, not G6)"] += 1
                if f["neg_self"] and not f["g2"]:
                    notes["negative Self, but no direct loop or a linked property (not G2)"] += 1
                if not f["g7"] and chain_into_empty(axioms(docs[i]), need_assertion=False):
                    notes["chain into an empty property, no assertion on a member (not G7)"] += 1
                if new.startswith(OTHER):
                    listed.setdefault(new, []).append(i)
            elif lab == O4:
                f = cache[i]
                o4["NF matches" if "NF" in f["groups"] else "NF does not match"] += 1
                if "NF" not in f["groups"]:
                    listed.setdefault("O4 without NF", []).append(i)
                if f["groups"] and f["groups"] != ["NF"]:
                    o4["also " + "+".join(g for g in f["groups"] if g != "NF")] += 1
            elif i in recorded and i in docs and chain_into_empty(axioms(docs[i])):
                g7_elsewhere[lab] += 1
                listed.setdefault(f"G7's pattern under '{lab}'", []).append(i)
            counts[new] += 1
            out.write(f"{i}\t{new}\n")

    print(f"{len(lines)} labels read; {sum(counts.values())} written to {out_path}")
    print("\nrefined labels (only the 'other' lines change):")
    for lab, n in counts.most_common():
        if lab.startswith(OTHER) or lab in LABEL.values():
            print(f"{n:>6}  {lab}")
    print(f"{sum(n for lab, n in counts.items() if lab.startswith(OTHER) or lab in LABEL.values()):>6}  "
          f"in all (was '{OTHER}')")
    print(f"\nO4 ('{O4}') lines:")
    for k, n in o4.most_common():
        print(f"{n:>6}  {k}")
    print("\nchecks:")
    for k, n in sorted(notes.items()):
        print(f"{n:>6}  {k}")
    print("\nG7's pattern under a recorded Openllet label (the frozen classifier placed them first):")
    for k, n in g7_elsewhere.most_common():
        print(f"{n:>6}  {k}")
    print(f"{sum(g7_elsewhere.values()):>6}  in all")
    print("\nindices (at most 30 each):")
    for k, ids in sorted(listed.items()):
        print(f"{len(ids):>6}  {k}: {' '.join(ids[:30])}")


if __name__ == "__main__":
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    main(*sys.argv[1:4])
