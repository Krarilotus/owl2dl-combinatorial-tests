#!/usr/bin/env python3
"""The probes behind the discrepancy classes of the small scope (the written verdicts):
for each class of disagreement between our reasoner, HermiT and Openllet, its
minimal witness from the scope and the metamorphic variants that locate the cause (a
harmless axiom added, a constructor spelled out, U replaced by a transitive property, the
properties renamed). Each probe carries the answer the OWL 2 Direct Semantics gives, worked
out by hand in its comment.

    python discrepancies.py write FILE                   the probes as `index<TAB>document`
    python discrepancies.py compare OURS REFS... [--record OUT]
                                                         answers against the expected ones
    python discrepancies.py classify DIR CASES [PER_CASE] a campaign's disagreements by class
    python discrepancies.py subsets CASES LIST OUT       every sub-ontology of the listed cases
    python discrepancies.py minimal SUBSETS OURS REFS... [--record OUT]
                                                         each case's minimal disagreeing
                                                         sub-ontologies, by class

`classify` reads a campaign directory of scope.py (DIR/ours.tsv, DIR/reference.tsv) and
the documents of its disagreements (the enumerator's `scope --only`). `subsets` and `minimal`
are the delta debugging: every non-empty subset of a case's axioms (the declarations kept),
answered by our reasoner (its checker's `--cases`) and the references, and per case the
subsets on which a reference still differs from our reasoner and no smaller one does.

The documents are the scope's (`smallscope::scope::document`): the same prefixes, every
entity declared, the questions about A, B, a, b (smallscope.Scope's code: `i`, or `c` and ten
bits for A sat, B sat, A ⊑ B, B ⊑ A, ⊤ ⊑ A, ⊤ ⊑ B, a : A, a : B, b : A, b : B). Our reasoner
answers them with its checker's `--cases FILE`, the references with `smallscope.Scope FILE OUT
hermit,openllet 20`.
"""

import pathlib
import re
import sys

PREFIXES = ("Prefix(:=<http://example.org/scope#>)Prefix(owl:=<http://www.w3.org/2002/07/owl#>)"
            "Prefix(rdf:=<http://www.w3.org/1999/02/22-rdf-syntax-ns#>)"
            "Prefix(rdfs:=<http://www.w3.org/2000/01/rdf-schema#>)"
            "Prefix(xsd:=<http://www.w3.org/2001/XMLSchema#>)Prefix(obo:=<http://purl.obolibrary.org/obo/>)")

U, BOT, BOTD = "owl:topObjectProperty", "owl:bottomObjectProperty", "owl:bottomDataProperty"
ZERO, ONE = '"0"^^xsd:integer', '"1"^^xsd:integer'


def inv(p):
    return f"ObjectInverseOf({p})"


def some(p, c):
    return f"ObjectSomeValuesFrom({p} {c})"


def only(p, c):
    return f"ObjectAllValuesFrom({p} {c})"


def neg(c):
    return f"ObjectComplementOf({c})"


# Expected codes (smallscope.Scope's), by what the questions' classes are.
FREE = "c1100000000"          # A and B unconstrained, a and b in neither
A_EMPTY = "c0110000000"       # A unsatisfiable, B unconstrained
B_EMPTY = "c1001000000"       # B unsatisfiable, A unconstrained
A_TOP = "c1101101010"         # A ≡ ⊤
A_IS_a = "c1100001000"        # A ≡ {a}
A_HAS_a_b = "c1100001010"     # a : A and b : A entailed, ⊤ ⊑ A not

PROBES = []


def probe(family, name, axioms, expected, why, declare_b=True):
    PROBES.append({"family": family, "name": name, "axioms": axioms, "expected": expected,
                   "why": why, "declare_b": declare_b})


# --- HermiT: the automaton of a non-simple property reached through its inverse ---------------
# ObjectPropertyInclusionManager builds r's automaton when r is reached from s (r ⊑ s) and
# caches it for r and r⁻ before r⁻'s own complex subproperty (U, or a transitive t, below
# r⁻) is connected; a negative assertion or ∀ over s then misses what that subproperty adds.
probe("hermit-automaton", "U below r⁻, alone",
      [f"SubObjectPropertyOf({U} {inv(':r')})", "NegativeObjectPropertyAssertion(:r :a :b)"], "i",
      "U ⊑ r⁻ makes r universal; ¬r(a, b) is violated (control: r is the top of the hierarchy)")
probe("hermit-automaton", "U below r⁻, r below s",
      ["SubObjectPropertyOf(:r :s)", f"SubObjectPropertyOf({U} {inv(':r')})",
       "NegativeObjectPropertyAssertion(:s :a :b)"], "i",
      "s ⊇ r ⊇ U⁻ = U is universal; ¬s(a, b) is violated (scope 4,4,4: both references consistent)")
probe("hermit-automaton", "transitive t below r⁻, ABox, alone",
      ["TransitiveObjectProperty(:t)", f"SubObjectPropertyOf(:t {inv(':r')})",
       "ObjectPropertyAssertion(:t :a :c)", "ObjectPropertyAssertion(:t :c :b)",
       "NegativeObjectPropertyAssertion(:r :b :a)"], "i",
      "t(a, b) by transitivity, so r(b, a) (control without r ⊑ s)")
probe("hermit-automaton", "transitive t below r⁻, r below s, ABox",
      ["TransitiveObjectProperty(:t)", f"SubObjectPropertyOf(:t {inv(':r')})",
       "SubObjectPropertyOf(:r :s)", "ObjectPropertyAssertion(:t :a :c)",
       "ObjectPropertyAssertion(:t :c :b)", "NegativeObjectPropertyAssertion(:s :b :a)"], "i",
      "t(a, b) by transitivity, so r(b, a) and s(b, a): SHI, no U")
probe("hermit-automaton", "transitive t below r⁻, r below s, ABox, ∀",
      ["TransitiveObjectProperty(:t)", f"SubObjectPropertyOf(:t {inv(':r')})",
       "SubObjectPropertyOf(:r :s)", "ObjectPropertyAssertion(:t :a :c)",
       "ObjectPropertyAssertion(:t :c :b)", f"ClassAssertion({only(':s', ':A')} :b)"], "c1100001000",
      "s(b, a) as above, so a : A")
for t, r, s in [(":t", ":r", ":s"), (":r", ":s", ":t"), (":s", ":t", ":r"), (":t", ":s", ":r"),
                (":r", ":t", ":s"), (":s", ":r", ":t"), (":p1", ":p2", ":p3"), (":z", ":y", ":x")]:
    probe("hermit-automaton", f"transitive {t} below {r}⁻, {r} below {s}, TBox, two steps",
          [f"TransitiveObjectProperty({t})", f"SubObjectPropertyOf({t} {inv(r)})",
           f"SubObjectPropertyOf({r} {s})",
           f"SubClassOf(:B {some(t, some(t, only(s, neg(':B'))))})"], B_EMPTY,
          "x : B has t-successors y, z; t(x, z) by transitivity, r(z, x), s(z, x), so x : ¬B: "
          "B is unsatisfiable (SHI TBox; the renamings vary HashSet order)")
probe("hermit-automaton", "transitive t below r⁻, r below s, TBox, one step",
      ["TransitiveObjectProperty(:t)", f"SubObjectPropertyOf(:t {inv(':r')})",
       "SubObjectPropertyOf(:r :s)", f"SubClassOf(:B {some(':t', only(':s', neg(':B')))})"], B_EMPTY,
      "one t step needs no transitivity: r(y, x) by the inclusion alone (control)")
probe("hermit-automaton", "transitive t below r, r inverse of s, TBox, two steps",
      ["TransitiveObjectProperty(:t)", "SubObjectPropertyOf(:t :r)", "InverseObjectProperties(:r :s)",
       f"SubClassOf(:B {some(':t', some(':t', only(':s', neg(':B'))))})"], B_EMPTY,
      "t(x, z), r(x, z), s(z, x): B is unsatisfiable (an inverse pair instead of r⁻)")
probe("hermit-automaton", "transitive t equivalent to r⁻, r below s, TBox, two steps",
      ["TransitiveObjectProperty(:t)", f"EquivalentObjectProperties(:t {inv(':r')})",
       "SubObjectPropertyOf(:r :s)", f"SubClassOf(:B {some(':t', some(':t', only(':s', neg(':B'))))})"],
      B_EMPTY, "t = r⁻ transitive: r(z, x), s(z, x); B is unsatisfiable")
# The OBO Relation Ontology's shape: has part transitive, part of its inverse, part of below
# overlaps (RO also has has part below overlaps).
HAS_PART, PART_OF, OVERLAPS = "obo:BFO_0000051", "obo:BFO_0000050", "obo:RO_0002131"
probe("hermit-automaton", "OBO: has part transitive, part of its inverse, part of below overlaps",
      [f"TransitiveObjectProperty({HAS_PART})", f"InverseObjectProperties({PART_OF} {HAS_PART})",
       f"SubObjectPropertyOf({PART_OF} {OVERLAPS})",
       f"SubClassOf(:B {some(HAS_PART, some(HAS_PART, only(OVERLAPS, neg(':B'))))})"], B_EMPTY,
      "x has part y has part z: x has part z, z part of x, z overlaps x, so x : ¬B")
probe("hermit-automaton", "OBO: as above, has part below overlaps too",
      [f"TransitiveObjectProperty({HAS_PART})", f"InverseObjectProperties({PART_OF} {HAS_PART})",
       f"SubObjectPropertyOf({PART_OF} {OVERLAPS})", f"SubObjectPropertyOf({HAS_PART} {OVERLAPS})",
       f"SubClassOf(:B {some(HAS_PART, some(HAS_PART, only(OVERLAPS, neg(':B'))))})"], B_EMPTY, "as above")
probe("hermit-automaton", "OBO: part of transitive, has part its inverse, has part below overlaps",
      [f"TransitiveObjectProperty({PART_OF})", f"InverseObjectProperties({PART_OF} {HAS_PART})",
       f"SubObjectPropertyOf({HAS_PART} {OVERLAPS})",
       f"SubClassOf(:B {some(PART_OF, some(PART_OF, only(OVERLAPS, neg(':B'))))})"], B_EMPTY,
      "x part of y part of z: z has part x, z overlaps x")

# --- Openllet: transitivity over ABox edges -----------------------------------------------------
probe("openllet-abox-transitive", "r transitive, ¬r(a, b)",
      ["TransitiveObjectProperty(:r)", "ObjectPropertyAssertion(:r :a :c)", "ObjectPropertyAssertion(:r :c :b)",
       "NegativeObjectPropertyAssertion(:r :a :b)"], "i", "r(a, b) by transitivity")
probe("openllet-abox-transitive", "t transitive below r, ¬r(a, b)",
      ["TransitiveObjectProperty(:t)", "SubObjectPropertyOf(:t :r)", "ObjectPropertyAssertion(:t :a :c)",
       "ObjectPropertyAssertion(:t :c :b)", "NegativeObjectPropertyAssertion(:r :a :b)"], "i",
      "t(a, b), so r(a, b)")
probe("openllet-abox-transitive", "r transitive, ∀r.A at a",
      ["TransitiveObjectProperty(:r)", "ObjectPropertyAssertion(:r :a :c)", "ObjectPropertyAssertion(:r :c :b)",
       f"ClassAssertion({only(':r', ':A')} :a)"], "c1100000010", "r(a, b): b : A")
probe("openllet-abox-transitive", "r transitive, ∀r⁻.A at b",
      ["TransitiveObjectProperty(:r)", "ObjectPropertyAssertion(:r :a :c)", "ObjectPropertyAssertion(:r :c :b)",
       f"ClassAssertion({only(inv(':r'), ':A')} :b)"], "c1100001000", "r(a, b): a : A")
probe("openllet-abox-transitive", "t transitive below r⁻, ∀r.A at b",
      ["TransitiveObjectProperty(:t)", f"SubObjectPropertyOf(:t {inv(':r')})", "ObjectPropertyAssertion(:t :a :c)",
       "ObjectPropertyAssertion(:t :c :b)", f"ClassAssertion({only(':r', ':A')} :b)"], "c1100001000",
      "t(a, b), r(b, a): a : A")
probe("openllet-abox-transitive", "t transitive below r, ∀r.A at a",
      ["TransitiveObjectProperty(:t)", "SubObjectPropertyOf(:t :r)", "ObjectPropertyAssertion(:t :a :c)",
       "ObjectPropertyAssertion(:t :c :b)", f"ClassAssertion({only(':r', ':A')} :a)"], "c1100000010",
      "t(a, b), r(a, b): b : A")

# --- HermiT: realisation of a class equivalent to ⊤ by cases --------------------------------------
probe("hermit-realisation", "A ≡ B ⊔ ¬B, r(a, b)",
      [f"EquivalentClasses(:A ObjectUnionOf(:B {neg(':B')}))", "ObjectPropertyAssertion(:r :a :b)"], A_TOP,
      "a and b in a role assertion")
probe("hermit-realisation", "A ≡ B ⊔ ¬B, C(a), C(b)",
      [f"EquivalentClasses(:A ObjectUnionOf(:B {neg(':B')}))", "ClassAssertion(:C :a)", "ClassAssertion(:C :b)"],
      A_TOP, "a and b in assertions of a named class")
probe("hermit-realisation", "A ≡ B ⊔ ¬B, B(a)",
      [f"EquivalentClasses(:A ObjectUnionOf(:B {neg(':B')}))", "ClassAssertion(:B :a)"], "c1101101110",
      "a : B, so a : A deterministically; b : A by cases")

# --- HermiT: keys over U ------------------------------------------------------------------------
# BuiltInPropertyManager axiomatises U (transitive, symmetric, every element U-related to an
# internal individual) only where its Checker sees U; the Checker doesn't visit keys.
probe("key-U", "key over U, different individuals",
      ["HasKey(owl:Thing (" + U + ") ())", "DifferentIndividuals(:a :b)"], "i",
      "a, b named, (a, a), (b, a) ∈ U, a named: the key makes a = b (Direct Semantics, HasKey)")
probe("key-U", "key over U, different individuals, U used elsewhere",
      ["HasKey(owl:Thing (" + U + ") ())", "DifferentIndividuals(:a :b)",
       f"ClassAssertion({some(U, 'owl:Thing')} :a)"], "i",
      "as above; the added assertion holds in every model (U is universal on a non-empty domain)")
probe("key-U", "key over U, A(a), b declared",
      ["HasKey(owl:Thing (" + U + ") ())", "ClassAssertion(:A :a)"], A_HAS_a_b,
      "b is named (declared, NAMED ⊇ every named individual of the vocabulary): b = a, b : A; "
      "an anonymous element is not named, so ⊤ ⋢ A")
probe("key-U", "key over U, A(a), b declared, U used elsewhere",
      ["HasKey(owl:Thing (" + U + ") ())", "ClassAssertion(:A :a)",
       f"ClassAssertion({some(U, 'owl:Thing')} :a)"], A_HAS_a_b, "as above")
probe("key-U", "U below r, key over r",
      [f"SubObjectPropertyOf({U} :r)", "HasKey(owl:Thing (:r) ())", "DifferentIndividuals(:a :b)"], "i",
      "r is universal: the key over r makes a = b")

# --- keys over an ordinary property: named individuals and the vocabulary ----------------------
probe("key-named", "key over r, everything r-related to a, A(a), b declared",
      ["HasKey(owl:Thing (:r) ())", "SubClassOf(owl:Thing ObjectHasValue(:r :a))", "ClassAssertion(:A :a)"],
      A_HAS_a_b, "b is named and r-related to the named a, as a is: b = a, b : A; ⊤ ⋢ A")
probe("key-named", "as above, b in an assertion",
      ["HasKey(owl:Thing (:r) ())", "SubClassOf(owl:Thing ObjectHasValue(:r :a))", "ClassAssertion(:A :a)",
       "ClassAssertion(owl:Thing :b)"], A_HAS_a_b, "as above (control: b in the ABox)")
probe("key-named", "satisfiability is not consistency with a fresh named individual",
      ["HasKey(owl:Thing (:r) ())", "SubClassOf(owl:Thing ObjectHasValue(:r :a))", "ClassAssertion(:A :a)",
       "DisjointClasses(:A :B)"], A_HAS_a_b,
      "B is satisfiable by an anonymous element; a named element of B would be a, which is A: a "
      "satisfiability test by a fresh named individual answers B unsatisfiable")
probe("key-named", "key over a transitive property",
      ["TransitiveObjectProperty(:r)", "ObjectPropertyAssertion(:r :a :c)", "ObjectPropertyAssertion(:r :c :e)",
       "ObjectPropertyAssertion(:r :b :e)", "HasKey(owl:Thing (:r) ())", "DifferentIndividuals(:a :b)"], "i",
      "(a, e) ∈ r by transitivity, (b, e) asserted, e named: a = b (the key reads r's extension)")
probe("key-named", "key over a property, no transitivity",
      ["ObjectPropertyAssertion(:r :a :c)", "ObjectPropertyAssertion(:r :c :e)",
       "ObjectPropertyAssertion(:r :b :e)", "HasKey(owl:Thing (:r) ())", "DifferentIndividuals(:a :b)"], FREE,
      "c = b by the key (both r-related to e); a and b share no r-successor (control)")

# --- HermiT: disjoint unions with a nominal or a complement (realisation) -----------------------
probe("hermit-realisation", "DisjointUnion(A, ∀U.⊥, {a})",
      [f"DisjointUnion(:A {only(U, 'owl:Nothing')} ObjectOneOf(:a))"], A_IS_a,
      "∀U.⊥ is empty on a non-empty domain: A ≡ {a}, b : A not entailed (scope 38042)")
probe("hermit-realisation", "A ≡ ∀U.⊥ ⊔ {a}",
      [f"EquivalentClasses(:A ObjectUnionOf({only(U, 'owl:Nothing')} ObjectOneOf(:a)))"], A_IS_a,
      "as above, without the disjointness")
probe("hermit-realisation", "A ≡ {a}", ["EquivalentClasses(:A ObjectOneOf(:a))"], A_IS_a, "control")
probe("hermit-realisation", "DisjointUnion(A, ∀U.⊥, {a}), b in the ABox",
      [f"DisjointUnion(:A {only(U, 'owl:Nothing')} ObjectOneOf(:a))", "ClassAssertion(owl:Thing :b)"],
      A_IS_a, "as above, b asserted")
probe("hermit-realisation", "DisjointUnion(A, ∀U.⊥, {a}), a ≠ b",
      [f"DisjointUnion(:A {only(U, 'owl:Nothing')} ObjectOneOf(:a))", "DifferentIndividuals(:a :b)"],
      A_IS_a, "as above, a ≠ b")
probe("hermit-realisation", "DisjointUnion(A, B, {a})", ["DisjointUnion(:A :B ObjectOneOf(:a))"],
      "c1101001000", "A ≡ B ⊔ {a}, a ∉ B: a : A, B ⊑ A, b : A not entailed")
probe("hermit-realisation", "DisjointUnion(A, d∋1, {b}), d(a, 0)",
      [f"DisjointUnion(:A DataHasValue(:d {ONE}) ObjectOneOf(:b))", f"DataPropertyAssertion(:d :a {ZERO})"],
      "c1100000010", "a may have only the value 0 and differ from b: a : A not entailed (scope 1122966)")
probe("hermit-realisation", "A ≡ d∋1 ⊔ {b}, disjoint, d(a, 0)",
      [f"EquivalentClasses(:A ObjectUnionOf(DataHasValue(:d {ONE}) ObjectOneOf(:b)))",
       f"DisjointClasses(DataHasValue(:d {ONE}) ObjectOneOf(:b))", f"DataPropertyAssertion(:d :a {ZERO})"],
      "c1100000010", "the disjoint union spelled out")
probe("hermit-realisation", "A ≡ d∋1 ⊔ {b}, d(a, 0)",
      [f"EquivalentClasses(:A ObjectUnionOf(DataHasValue(:d {ONE}) ObjectOneOf(:b)))",
       f"DataPropertyAssertion(:d :a {ZERO})"], "c1100000010", "without the disjointness")
probe("hermit-realisation", "DisjointUnion(A, d∋1, {b}), d(a, 0), a ≠ b",
      [f"DisjointUnion(:A DataHasValue(:d {ONE}) ObjectOneOf(:b))", f"DataPropertyAssertion(:d :a {ZERO})",
       "DifferentIndividuals(:a :b)"], "c1100000010", "a ≠ b explicit")
probe("hermit-realisation", "DisjointUnion(A, B, ¬B)", [f"DisjointUnion(:A :B {neg(':B')})"], A_TOP,
      "A ≡ B ⊔ ¬B ≡ ⊤: a : A, b : A (scope 36674)")
probe("hermit-realisation", "A ≡ B ⊔ ¬B", [f"EquivalentClasses(:A ObjectUnionOf(:B {neg(':B')}))"], A_TOP,
      "the same without the disjointness")
probe("hermit-realisation", "B ⊑ A, ¬B ⊑ A", ["SubClassOf(:B :A)", f"SubClassOf({neg(':B')} :A)"], A_TOP,
      "the same as two inclusions")
probe("hermit-realisation", "⊤ ⊑ A", ["SubClassOf(owl:Thing :A)"], A_TOP, "control")
probe("hermit-realisation", "DisjointUnion(A, B, ¬B), a and b in the ABox",
      [f"DisjointUnion(:A :B {neg(':B')})", "ClassAssertion(owl:Thing :a)", "ClassAssertion(owl:Thing :b)"],
      A_TOP, "as above, a and b asserted")

# --- Openllet --------------------------------------------------------------------------------
probe("openllet-U", "∀U.A at a", [f"ClassAssertion({only(U, ':A')} :a)"], A_TOP,
      "U relates a to every element: A ≡ ⊤")
probe("openllet-U", "∃U.{a} ⊑ A", [f"SubClassOf(ObjectHasValue({U} :a) :A)"], A_TOP,
      "∃U.{a} is ⊤: A ≡ ⊤")
probe("openllet-U", "U ⊑ r, ¬r(a, b)", [f"SubObjectPropertyOf({U} :r)",
                                        "NegativeObjectPropertyAssertion(:r :a :b)"], "i", "r is universal")
probe("openllet-U", "U ∘ U ⊑ r, r ⊑ ⊥", [f"SubObjectPropertyOf(ObjectPropertyChain({U} {U}) :r)",
                                        f"SubObjectPropertyOf(:r {BOT})"], "i", "r is universal and empty")
probe("openllet-cardinality", "≥ 0 r.⊥ at a", ["ClassAssertion(ObjectMinCardinality(0 :r owl:Nothing) :a)"],
      FREE, "≥ 0 r.C is ⊤")
probe("openllet-cardinality", "≥ 0 r.B at a", ["ClassAssertion(ObjectMinCardinality(0 :r :B) :a)"], FREE,
      "≥ 0 r.C is ⊤")
probe("openllet-cardinality", "≥ 0 r.⊤ at a", ["ClassAssertion(ObjectMinCardinality(0 :r owl:Thing) :a)"],
      FREE, "≥ 0 r.C is ⊤")
probe("openllet-cardinality", "A ⊑ ≥ 0 r.⊥", ["SubClassOf(:A ObjectMinCardinality(0 :r owl:Nothing))"], FREE,
      "≥ 0 r.C is ⊤")
probe("openllet-cardinality", "≤ 0 r.⊥ at a", ["ClassAssertion(ObjectMaxCardinality(0 :r owl:Nothing) :a)"],
      FREE, "≤ 0 r.⊥ is ⊤")
probe("openllet-cardinality", "≥ 0 d at a", ["ClassAssertion(DataMinCardinality(0 :d xsd:integer) :a)"],
      FREE, "≥ 0 d.D is ⊤")
probe("openllet-nominal", "≥ 2 r.{a} at a", ["ClassAssertion(ObjectMinCardinality(2 :r ObjectOneOf(:a)) :a)"],
      "i", "{a} has one element")
probe("openllet-nominal", "≥ 2 r.{a, b} at a",
      ["ClassAssertion(ObjectMinCardinality(2 :r ObjectOneOf(:a :b)) :a)"], FREE, "a ≠ b is possible")
probe("openllet-nominal", "≥ 3 r.{a, b} at a",
      ["ClassAssertion(ObjectMinCardinality(3 :r ObjectOneOf(:a :b)) :a)"], "i", "{a, b} has at most two")
probe("openllet-nominal", "A ≡ {a}, ≥ 2 r.A at b",
      ["EquivalentClasses(:A ObjectOneOf(:a))", "ClassAssertion(ObjectMinCardinality(2 :r :A) :b)"], "i",
      "the nominal behind a name")
probe("openllet-nominal", "A ⊑ ≥ 2 r.{a}", ["SubClassOf(:A ObjectMinCardinality(2 :r ObjectOneOf(:a)))"],
      A_EMPTY, "A is unsatisfiable")
probe("openllet-self", "Self(r) and Self(r⁻) disjoint, a : Self(r)",
      [f"DisjointClasses(ObjectHasSelf(:r) ObjectHasSelf({inv(':r')}))", "ClassAssertion(ObjectHasSelf(:r) :a)"],
      "i", "r(a, a) is r⁻(a, a)")
probe("openllet-self", "a : Self(r) ⊓ ¬Self(r⁻)",
      ["ClassAssertion(ObjectHasSelf(:r) :a)", f"ClassAssertion({neg('ObjectHasSelf(' + inv(':r') + ')')} :a)"],
      "i", "r(a, a) is r⁻(a, a)")
probe("openllet-self", "DisjointUnion(A, Self(r), Self(r⁻))",
      [f"DisjointUnion(:A ObjectHasSelf(:r) ObjectHasSelf({inv(':r')}))"], A_EMPTY,
      "the two are one class, disjoint from itself: A ≡ ⊥ (scope 800)")
probe("openllet-bottom", "⊥D(a, 0)", [f"DataPropertyAssertion({BOTD} :a {ZERO})"], "i", "⊥D is empty")
probe("openllet-bottom", "d ⊑ ⊥D, d(a, 0)", [f"SubDataPropertyOf(:d {BOTD})", f"DataPropertyAssertion(:d :a {ZERO})"],
      "i", "⊥D is empty")
probe("openllet-bottom", "A ⊑ ⊥D∋0", [f"SubClassOf(:A DataHasValue({BOTD} {ZERO}))"], A_EMPTY, "⊥D is empty")
probe("openllet-bottom", "⊥R(a, b)", [f"ObjectPropertyAssertion({BOT} :a :b)"], "i", "⊥R is empty")
probe("openllet-bottom", "r ⊑ ⊥R, r(a, b)", [f"SubObjectPropertyOf(:r {BOT})", "ObjectPropertyAssertion(:r :a :b)"],
      "i", "⊥R is empty")
probe("openllet-bottom", "A ⊑ ∃⊥R.⊤", [f"SubClassOf(:A {some(BOT, 'owl:Thing')})"], A_EMPTY, "⊥R is empty")

# --- the specification ---------------------------------------------------------------------------
# Operands are sets (Structural Specification §3: duplicates SHOULD be eliminated), which
# leaves DisjointClasses(A A) one operand where the grammar asks for two; read as a list
# (Direct Semantics: j ≠ k over the operands as written) it makes A empty.
probe("specification", "DisjointClasses(A A)", ["DisjointClasses(:A :A)"], FREE,
      "as a set: one operand, no constraint (as a list: A ≡ ⊥, c0110000000)")
probe("specification", "DisjointUnion(A, B, B)", ["DisjointUnion(:A :B :B)"], "c1111000000",
      "as a set: A ≡ B (as a list: B ∩ B = ∅, A ≡ B ≡ ⊥, c0011000000)")
# NAMED contains every named individual of the vocabulary V the question is asked over
# (Direct Semantics §2.2, §4), not only those the ontology mentions: b, named only in the
# question, is subject to the key.
probe("specification", "key over r, everything r-related to a, A(a), b only in the question",
      ["HasKey(owl:Thing (:r) ())", "SubClassOf(owl:Thing ObjectHasValue(:r :a))", "ClassAssertion(:A :a)"],
      A_HAS_a_b, "b ∈ V is named and r-related to a: b = a, b : A (by the letter of §2.2; "
      "c1100001000 if NAMED were the ontology's individuals)", declare_b=False)
probe("specification", "key over U, A(a), U used elsewhere, b only in the question",
      ["HasKey(owl:Thing (" + U + ") ())", "ClassAssertion(:A :a)", f"ClassAssertion({some(U, 'owl:Thing')} :a)"],
      A_HAS_a_b, "as above", declare_b=False)


ENTITY = re.compile(r"(?<![\w#])((?:obo)?:[A-Za-z][\w]*)")
CLASSES, DATA = {":A", ":B", ":C"}, {":d"}
INDIVIDUALS = {":a", ":b", ":c", ":e"}


def document(index, axioms, declare_b=True):
    used = set(ENTITY.findall(" ".join(axioms))) | {":A", ":B", ":a"} | ({":b"} if declare_b else set())
    decl = []
    for e in sorted(used):
        kind = ("Class" if e in CLASSES else "DataProperty" if e in DATA
                else "NamedIndividual" if e in INDIVIDUALS else "ObjectProperty")
        decl.append(f"Declaration({kind}({e}))")
    return (PREFIXES + f"Ontology(<urn:smallscope:probe:{index}> " + " ".join(decl + axioms) + ")")


def write(path):
    lines = [f"{i}\t{document(i, p['axioms'], p['declare_b'])}" for i, p in enumerate(PROBES)]
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines) + "\n")
    print(f"{len(lines)} probes in {path}")


def answers(path):
    out = {}
    for line in pathlib.Path(path).read_text(encoding="utf-8").splitlines():
        f = line.split("\t")
        if len(f) >= 3 and f[1] in ("hermit", "openllet"):
            out.setdefault(int(f[0]), {})[f[1]] = f[2].split(" ")[0]
        elif len(f) >= 3:
            out.setdefault(int(f[0]), {})["ours"] = f[1].split(" ")[0] + (" " + f[2] if f[1].startswith("c") else "")
    return out


def compare(ours, refs, record=None):
    got = answers(ours)
    for r in refs:
        for i, a in answers(r).items():
            got.setdefault(i, {}).update(a)
    if record:
        lines = ["# The probes (discrepancies.py write) and their answers (compare --record): "
                 "index, family, probe, the Direct Semantics' answer, our reasoner's (with its certificates), "
                 "HermiT's, Openllet's ('then': a second asking of the same reasoner answered differently)."]
        raw = {}
        for r in refs:
            for line in pathlib.Path(r).read_text(encoding="utf-8").splitlines():
                f = line.split("\t")
                if len(f) >= 3:
                    raw[(int(f[0]), f[1])] = f[2][:60]
        for i, p in enumerate(PROBES):
            a = got.get(i, {})
            lines.append("\t".join([str(i), p["family"], p["name"], p["expected"], a.get("ours", "-"),
                                    raw.get((i, "hermit"), "-"), raw.get((i, "openllet"), "-")]))
        with open(record, "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(lines) + "\n")
    family = None
    for i, p in enumerate(PROBES):
        if p["family"] != family:
            family = p["family"]
            print(f"\n## {family}")
        a = got.get(i, {})
        cells = []
        for name in ("ours", "hermit", "openllet"):
            code = a.get(name, "-")
            mark = "" if code.split(" ")[0] == p["expected"] else " ✗"
            cells.append(f"{name} {code}{mark}")
        print(f"{i:>3} {p['name']}: expected {p['expected']}; " + "; ".join(cells))


def decided(code):
    return code == "i" or (code.startswith("c") and len(code) == 11)


INSTANCE_BITS = range(7, 11)  # a : A, a : B, b : A, b : B in a code


def cause(ours, refs, text):
    """The classes of a disagreement of the small scope (the written verdicts), one per
    reference that differs from our reasoner: our reasoner's code, the references' decided codes, the
    case's axioms."""
    if not refs:
        return ["no reference answers"]
    return [why(who, ours, refs[who], text) for who in sorted(refs) if refs[who] != ours]


def why(who, ours, theirs, text):
    """The class of `who`'s answer `theirs` differing from our reasoner's `ours` on `text`."""
    top = U in text
    if who == "openllet":
        if "HasKey" in text and top:
            return "openllet: key over U"
        if re.search(r"Object(Min|Exact)Cardinality\(0 ", text) and "owl:Nothing" in text:
            return "openllet: ≥ 0 r.⊥ simplified to ⊥"
        if re.search(r"Object(Min|Exact)Cardinality\([23] (ObjectInverseOf\(:\w+\)|:\w+) ObjectOneOf\(:\w+\)\)", text):
            return "openllet: ≥ n r.{a} (inequality on a merged node)"
        if "ObjectHasSelf" in text and "ObjectInverseOf" in text:
            return "openllet: a self-loop not seen through the inverse"
        if top:
            return "openllet: U not universal"
        if BOTD in text:
            return "openllet: a property below ⊥D not empty"
        return "openllet: other"
    if "HasKey" in text and top:
        return "hermit: key over U (U not axiomatised)"
    if top and theirs.startswith("c") and ours == "i" and "ObjectProperty" in text:
        return "hermit: automaton of a property below an inverse"
    if theirs.startswith("c") and ours.startswith("c"):
        diff = [k for k in INSTANCE_BITS if theirs[k] != ours[k]]
        if diff and all(k in INSTANCE_BITS for k in range(1, 11) if theirs[k] != ours[k]):
            if all(theirs[k] == "1" for k in diff):
                return "hermit: realisation, a type read through a nondeterministic merge"
            if all(theirs[k] == "0" for k in diff):
                return "hermit: realisation, an instance pushed up after the check"
    return "hermit: other"


def classify(directory, cases, per_case=None):
    """Counts a campaign's disagreements (DIR/ours.tsv, DIR/reference.tsv, scope.py's) by
    class; CASES holds their documents (`examples/scope --only`). With PER_CASE, also
    writes one line per disagreeing case and class: `index<TAB>class`."""
    import collections
    labels = open(per_case, "w", encoding="utf-8", newline="\n") if per_case else None
    texts = {}
    for line in pathlib.Path(cases).read_text(encoding="utf-8").splitlines():
        i, _, doc = line.partition("\t")
        texts[i] = doc[doc.find("NamedIndividual(:b))") + len("NamedIndividual(:b))"):]
    refs = collections.defaultdict(dict)
    for line in open(pathlib.Path(directory) / "reference.tsv", encoding="utf-8"):
        f = line.rstrip("\n").split("\t")
        if len(f) >= 3 and decided(f[2]):
            refs[f[0]][f[1]] = f[2]
    counts, first = collections.Counter(), {}
    for line in open(pathlib.Path(directory) / "ours.tsv", encoding="utf-8"):
        i, code = line.split("\t")[:2]
        r = refs.get(i, {})
        if decided(code) and r and set(r.values()) == {code}:
            continue
        if i not in texts:
            continue
        for c in cause(code, r, texts[i]):
            counts[c] += 1
            first.setdefault(c, (i, texts[i].strip()))
            if labels:
                labels.write(f"{i}\t{c}\n")
    if labels:
        labels.close()
    for c, n in counts.most_common():
        print(f"{n:>5}  {c}\n       e.g. {first[c][0]}: {first[c][1][:160]}")
    print(f"{sum(counts.values()):>5}  in all")


def axioms_of(document):
    """A case document's header (prefixes, `Ontology(<iri>`, declarations) and its other
    axioms, split at the top level."""
    head = document[:document.index("Ontology(")]
    body = document[document.index("Ontology(") + len("Ontology("):-1].strip()
    iri = body[:body.index(">") + 1]
    body = body[len(iri):]
    parts, depth, start = [], 0, 0
    for k, ch in enumerate(body):
        if ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
            if depth == 0:
                parts.append(body[start:k + 1].strip())
                start = k + 1
    decl = [p for p in parts if p.startswith("Declaration(")]
    rest = [p for p in parts if not p.startswith("Declaration(")]
    return head, iri, decl, rest


def subsets(cases, wanted, out):
    """Every non-empty sub-ontology of the cases WANTED lists (by axioms; the declarations
    kept), as `index<TAB>document`, the index `case * 64 + mask` (at most six axioms)."""
    want = set(pathlib.Path(wanted).read_text().split())
    lines = []
    for line in pathlib.Path(cases).read_text(encoding="utf-8").splitlines():
        i, _, doc = line.partition("\t")
        if i not in want:
            continue
        head, iri, decl, rest = axioms_of(doc)
        assert len(rest) <= 6, (i, rest)
        for mask in range(1, 1 << len(rest)):
            chosen = [a for k, a in enumerate(rest) if mask >> k & 1]
            lines.append(f"{int(i) * 64 + mask}\t{head}Ontology({iri} {' '.join(decl + chosen)})")
    with open(out, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines) + "\n")
    print(f"{len(lines)} sub-ontologies of {len(want)} cases in {out}")


def minimal(subsets_file, ours_file, refs):
    """Per case: its minimal sub-ontologies (`subsets`' output; by axioms) on which a
    reference that answers differs from our reasoner, with the class of each (`cause`). Our reasoner's
    answers on the witnesses are the ones the probes and the hand proofs of the
    written verdicts check."""
    import collections
    docs = {}
    for line in pathlib.Path(subsets_file).read_text(encoding="utf-8").splitlines():
        i, _, doc = line.partition("\t")
        docs[int(i)] = " ".join(axioms_of(doc)[3])
    ours = {}
    for line in pathlib.Path(ours_file).read_text(encoding="utf-8").splitlines():
        f = line.split("\t")
        ours[int(f[0])] = f[1]
    theirs = collections.defaultdict(dict)
    for r in refs:
        for line in pathlib.Path(r).read_text(encoding="utf-8").splitlines():
            f = line.split("\t")
            if len(f) >= 3 and decided(f[2].split(" ")[0]):
                theirs[int(f[0])][f[1]] = f[2].split(" ")[0]
    by_case = collections.defaultdict(dict)
    for index, code in ours.items():
        by_case[index // 64][index % 64] = code
    classes, witnesses = collections.Counter(), collections.defaultdict(dict)
    for case, masks in sorted(by_case.items()):
        bad = {m for m, code in masks.items()
               if decided(code) and any(c != code for c in theirs.get(case * 64 + m, {}).values())}
        least = [m for m in bad if not any(o != m and o & m == o for o in bad)]
        for m in least:
            index = case * 64 + m
            text = docs[index]
            for c in cause(ours[index], theirs[index], text):
                answers = " ".join(f"{k}={v}" for k, v in sorted(theirs[index].items()))
                witnesses[c].setdefault(text, f"ours={ours[index]} {answers}")
                classes[c] += 1
    print("cases' minimal witnesses per class (a witness counted once per case it minimises)")
    for c, n in classes.most_common():
        shortest = sorted(witnesses[c], key=len)
        print(f"{n:>5}  {c}: {len(shortest)} distinct witnesses; the smallest:\n       {shortest[0][:220]}")
    return witnesses


def record_witnesses(witnesses, out, k):
    """The `k` smallest distinct witnesses of each class, `class<TAB>answers<TAB>axioms`."""
    lines = ["# The smallest minimal witnesses per discrepancy class (the written verdicts; "
             "discrepancies.py minimal): class, the answers (smallscope.Scope's codes), the axioms "
             "(over the scope's universe, every entity declared)."]
    for c in sorted(witnesses):
        for text in sorted(witnesses[c], key=len)[:k]:
            lines.append(f"{c}\t{witnesses[c][text]}\t{text}")
    with open(out, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines) + "\n")


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    if sys.argv[1] == "subsets":
        subsets(sys.argv[2], sys.argv[3], sys.argv[4])
        sys.exit(0)
    if sys.argv[1] == "minimal":
        args = sys.argv[2:]
        out = None
        if "--record" in args:
            at = args.index("--record")
            out = args[at + 1]
            args = args[:at] + args[at + 2:]
        found = minimal(args[0], args[1], args[2:])
        if out:
            record_witnesses(found, out, 8)
        sys.exit(0)
    if sys.argv[1] == "write":
        write(sys.argv[2])
    elif sys.argv[1] == "compare":
        args = sys.argv[2:]
        record = None
        if "--record" in args:
            at = args.index("--record")
            record = args[at + 1]
            args = args[:at] + args[at + 2:]
        compare(args[0], args[1:], record)
    elif sys.argv[1] == "classify":
        classify(sys.argv[2], sys.argv[3], sys.argv[4] if len(sys.argv) > 4 else None)
    else:
        sys.exit(__doc__)
