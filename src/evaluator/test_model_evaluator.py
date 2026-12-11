# SPDX-License-Identifier: MIT OR Apache-2.0
"""Specification unit tests for every OWL 2 DL construct in the model evaluator.

Each test states the W3C OWL 2 Direct Semantics condition it verifies and checks
both a satisfying structure and a violating structure.
"""

from __future__ import annotations

import pathlib
import sys
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

from model_evaluator import evaluate_test

PREFIXES = (
    "Prefix(:=<http://example.org/scope#>)"
    "Prefix(owl:=<http://www.w3.org/2002/07/owl#>)"
    "Prefix(rdf:=<http://www.w3.org/1999/02/22-rdf-syntax-ns#>)"
    "Prefix(rdfs:=<http://www.w3.org/2000/01/rdf-schema#>)"
    "Prefix(xsd:=<http://www.w3.org/2001/XMLSchema#>)"
)

BASE_DECLS = (
    "Declaration(Class(:A)) Declaration(Class(:B)) "
    "Declaration(ObjectProperty(:r)) Declaration(ObjectProperty(:s)) "
    "Declaration(DataProperty(:d)) "
    "Declaration(NamedIndividual(:a)) Declaration(NamedIndividual(:b))"
)


def ont(*axioms: str, with_dt: bool = False) -> str:
    extra = " Declaration(Datatype(:dt))" if with_dt else ""
    body = " ".join(axioms)
    return f"{PREFIXES}Ontology(<urn:test:ont> {BASE_DECLS}{extra} {body})"


def conc(*axioms: str) -> str:
    body = " ".join(axioms)
    return f"{PREFIXES}Ontology(<urn:test:conc> {BASE_DECLS} {body})"


def make_fof_model(
    n_obj: int,
    *,
    c_A: set[int] | None = None,
    c_B: set[int] | None = None,
    p_r: set[tuple[int, int]] | None = None,
    p_s: set[tuple[int, int]] | None = None,
    i_a: int | None = 1,
    i_b: int | None = 1,
    named: set[int] | None = None,
) -> str:
    """Build a single-sorted ($i) TFF FiniteModel block."""
    elems = [f"'fmb_$i_{i}'" for i in range(1, n_obj + 1)]
    lines = ["% SZS status Satisfiable", "% SZS output start FiniteModel"]
    for i, e in enumerate(elems, 1):
        lines.append(f"tff('declare_$i{i}',type,{e}:$i).")
    disj = " | ".join(f"X = {e}" for e in elems)
    lines.append(f"tff('finite_domain_$i',axiom, ! [X:$i] : ( {disj} ) ).")
    if n_obj > 1:
        neqs = [
            f"{elems[i]} != {elems[j]}"
            for i in range(n_obj)
            for j in range(i + 1, n_obj)
        ]
        lines.append(f"tff('distinct_domain_$i',axiom, {' & '.join(neqs)} ).")
    if i_a is not None:
        lines.append("tff(declare_i_a,type,i_a:$i).")
        lines.append(f"tff(i_a_definition,axiom,i_a = {elems[i_a - 1]}).")
    if i_b is not None:
        lines.append("tff(declare_i_b,type,i_b:$i).")
        lines.append(f"tff(i_b_definition,axiom,i_b = {elems[i_b - 1]}).")
    for name, vals in [("named", named), ("c_A", c_A), ("c_B", c_B)]:
        if vals is not None:
            lines.append(f"tff(declare_{name},type,{name}: ($i) > $o).")
            lits = [
                f"{name}({e})" if idx in vals else f"~{name}({e})"
                for idx, e in enumerate(elems, 1)
            ]
            lines.append(f"tff(predicate_{name},axiom, {' & '.join(lits)} ).")
    for name, pairs in [("p_r", p_r), ("p_s", p_s)]:
        if pairs is not None:
            lines.append(f"tff(declare_{name},type,{name}: ($i * $i) > $o).")
            lits = [
                f"{name}({elems[i - 1]},{elems[j - 1]})"
                if (i, j) in pairs
                else f"~{name}({elems[i - 1]},{elems[j - 1]})"
                for i in range(1, n_obj + 1)
                for j in range(1, n_obj + 1)
            ]
            lines.append(f"tff(predicate_{name},axiom, {' & '.join(lits)} ).")
    lines.append("% SZS output end FiniteModel")
    return "\n".join(lines)


def make_tff_model(
    n_obj: int,
    *,
    c_A: set[int] | None = None,
    c_B: set[int] | None = None,
    p_r: set[tuple[int, int]] | None = None,
    p_s: set[tuple[int, int]] | None = None,
    i_a: int = 1,
    i_b: int = 1,
    dp_d: set[tuple[int, int]] | None = None,
    lit_0: int = 1,
    lit_1: int = 5,
    dt_int: set[int] | None = None,
    dt_str: set[int] | None = None,
    dt_le0: set[int] | None = None,
    dt_ge1: set[int] | None = None,
    dt_def_dt: set[int] | None = None,
    n_dat: int = 14,
) -> str:
    """Build a two-sorted (obj, dat) TFF FiniteModel block.

    Default 14-element data layout:
      1: 0 (lit_int_0), 2..4: negative ints, 5: 1 (lit_int_1), 6..8: ints >= 2,
      9..11: strings, 12..14: other rdfs:Literal values.
    """
    if dt_le0 is None:
        dt_le0 = {1, 2, 3, 4}
    if dt_ge1 is None:
        dt_ge1 = {5, 6, 7, 8}
    if dt_int is None:
        dt_int = dt_le0 | dt_ge1
    if dt_str is None:
        dt_str = {9, 10, 11}
    objs = [f"fmb_obj_{i}" for i in range(1, n_obj + 1)]
    dats = [f"fmb_dat_{i}" for i in range(1, n_dat + 1)]
    lines = [
        "% SZS status Satisfiable",
        "% SZS output start FiniteModel",
        "tff('declare_$i1',type,'fmb_$i_1':$i).",
        "tff('finite_domain_$i',axiom, ! [X:$i] : ( X = 'fmb_$i_1' ) ).",
        "tff(declare_obj,type,obj:$tType).",
    ]
    for i, o in enumerate(objs, 1):
        lines.append(f"tff(declare_obj{i},type,{o}:obj).")
    lines.append(
        f"tff(finite_domain_obj,axiom, ! [X:obj] : ( {' | '.join(f'X = {o}' for o in objs)} ) )."
    )
    if n_obj > 1:
        neqs = [f"{objs[i]} != {objs[j]}" for i in range(n_obj) for j in range(i + 1, n_obj)]
        lines.append(f"tff(distinct_domain_obj,axiom, {' & '.join(neqs)} ).")
    lines.append("tff(declare_dat,type,dat:$tType).")
    for i, d in enumerate(dats, 1):
        lines.append(f"tff(declare_dat{i},type,{d}:dat).")
    lines.append(
        f"tff(finite_domain_dat,axiom, ! [X:dat] : ( {' | '.join(f'X = {d}' for d in dats)} ) )."
    )
    if n_dat > 1:
        neqs = [f"{dats[i]} != {dats[j]}" for i in range(n_dat) for j in range(i + 1, n_dat)]
        lines.append(f"tff(distinct_domain_dat,axiom, {' & '.join(neqs)} ).")
    lines.append("tff(declare_i_a,type,i_a:obj).")
    lines.append(f"tff(i_a_definition,axiom,i_a = {objs[i_a - 1]}).")
    lines.append("tff(declare_i_b,type,i_b:obj).")
    lines.append(f"tff(i_b_definition,axiom,i_b = {objs[i_b - 1]}).")
    lines.append("tff(declare_lit_int_0,type,lit_int_0:dat).")
    lines.append(f"tff(lit_int_0_definition,axiom,lit_int_0 = {dats[lit_0 - 1]}).")
    lines.append("tff(declare_lit_int_1,type,lit_int_1:dat).")
    lines.append(f"tff(lit_int_1_definition,axiom,lit_int_1 = {dats[lit_1 - 1]}).")
    for name, vals in [("c_A", c_A if c_A is not None else set()), ("c_B", c_B if c_B is not None else set())]:
        lines.append(f"tff(declare_{name},type,{name}: (obj) > $o).")
        lits = [f"{name}({o})" if idx in vals else f"~{name}({o})" for idx, o in enumerate(objs, 1)]
        lines.append(f"tff(predicate_{name},axiom, {' & '.join(lits)} ).")
    for name, pairs in [("p_r", p_r), ("p_s", p_s)]:
        if pairs is not None:
            lines.append(f"tff(declare_{name},type,{name}: (obj * obj) > $o).")
            lits = [
                f"{name}({objs[i - 1]},{objs[j - 1]})"
                if (i, j) in pairs
                else f"~{name}({objs[i - 1]},{objs[j - 1]})"
                for i in range(1, n_obj + 1)
                for j in range(1, n_obj + 1)
            ]
            lines.append(f"tff(predicate_{name},axiom, {' & '.join(lits)} ).")
    if dp_d is not None:
        lines.append("tff(declare_dp_d,type,dp_d: (obj * dat) > $o).")
        lits = [
            f"dp_d({objs[i - 1]},{dats[j - 1]})"
            if (i, j) in dp_d
            else f"~dp_d({objs[i - 1]},{dats[j - 1]})"
            for i in range(1, n_obj + 1)
            for j in range(1, n_dat + 1)
        ]
        lines.append(f"tff(predicate_dp_d,axiom, {' & '.join(lits)} ).")
    for name, vals in [
        ("dt_integer", dt_int),
        ("dt_string", dt_str),
        ("dt_int_le0", dt_le0),
        ("dt_int_ge1", dt_ge1),
        ("dt_def_dt", dt_def_dt),
    ]:
        if vals is not None:
            lines.append(f"tff(declare_{name},type,{name}: (dat) > $o).")
            lits = [f"{name}({d})" if idx in vals else f"~{name}({d})" for idx, d in enumerate(dats, 1)]
            lines.append(f"tff(predicate_{name},axiom, {' & '.join(lits)} ).")
    lines.append("% SZS output end FiniteModel")
    return "\n".join(lines)


class TestClassExpressionsAndAxioms(unittest.TestCase):
    def test_builtin_classes_and_subclass(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.2.3 & 2.3.1 (SubClassOf, owl:Thing, owl:Nothing):
        # (owl:Thing)^C = Delta_I, (owl:Nothing)^C = empty, SubClassOf(C1 C2) iff C1^C <= C2^C.
        o = ont("SubClassOf(owl:Thing :A)", "SubClassOf(:B owl:Nothing)")
        ok = make_fof_model(2, c_A={1, 2}, c_B=set())
        bad_thing = make_fof_model(2, c_A={1}, c_B=set())
        bad_nothing = make_fof_model(2, c_A={1, 2}, c_B={2})
        self.assertEqual(evaluate_test("ConsistencyTest", o, ok).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_thing).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_nothing).verdict, "refuted")

    def test_boolean_class_expressions(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.2.3 Table 3:
        # ObjectIntersectionOf = cap, ObjectUnionOf = cup, ObjectComplementOf = Delta_I \ CE^C.
        o = ont(
            "SubClassOf(ObjectIntersectionOf(:A :B) owl:Nothing)",
            "SubClassOf(owl:Thing ObjectUnionOf(:A ObjectComplementOf(:A)))",
            "SubClassOf(ObjectComplementOf(:A) :B)",
        )
        ok = make_fof_model(2, c_A={1}, c_B={2})
        bad_overlap = make_fof_model(2, c_A={1}, c_B={1, 2})
        bad_gap = make_fof_model(2, c_A={1}, c_B=set())
        self.assertEqual(evaluate_test("ConsistencyTest", o, ok).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_overlap).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_gap).verdict, "refuted")

    def test_object_one_of(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.2.3 Table 3:
        # (ObjectOneOf(a1 ... an))^C = {a1^I, ..., an^I}.
        o = ont("EquivalentClasses(:A ObjectOneOf(:a :b))")
        ok = make_fof_model(3, c_A={1, 2}, i_a=1, i_b=2)
        bad = make_fof_model(3, c_A={1, 2, 3}, i_a=1, i_b=2)
        self.assertEqual(evaluate_test("ConsistencyTest", o, ok).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad).verdict, "refuted")

    def test_object_some_and_all_values_from(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.2.3 Table 3:
        # ObjectSomeValuesFrom(OPE CE) = {x | exists y in CE^C: (x,y) in OPE^OP};
        # ObjectAllValuesFrom(OPE CE) = {x | forall y: (x,y) in OPE^OP -> y in CE^C}.
        o = ont(
            "SubClassOf(:A ObjectSomeValuesFrom(:r :B))",
            "SubClassOf(:A ObjectAllValuesFrom(:r :B))",
        )
        ok = make_fof_model(2, c_A={1}, c_B={2}, p_r={(1, 2)})
        bad_some = make_fof_model(2, c_A={1}, c_B={2}, p_r=set())
        bad_all = make_fof_model(2, c_A={1}, c_B={2}, p_r={(1, 2), (1, 1)})
        self.assertEqual(evaluate_test("ConsistencyTest", o, ok).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_some).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_all).verdict, "refuted")

    def test_object_has_value_and_has_self(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.2.3 Table 3:
        # ObjectHasValue(OPE a) = {x | (x, a^I) in OPE^OP};
        # ObjectHasSelf(OPE) = {x | (x, x) in OPE^OP}.
        o = ont(
            "SubClassOf(:A ObjectHasValue(:r :b))",
            "SubClassOf(:B ObjectHasSelf(:s))",
        )
        ok = make_fof_model(2, c_A={1}, c_B={2}, p_r={(1, 2)}, p_s={(2, 2)}, i_b=2)
        bad_val = make_fof_model(2, c_A={1}, c_B={2}, p_r={(1, 1)}, p_s={(2, 2)}, i_b=2)
        bad_self = make_fof_model(2, c_A={1}, c_B={2}, p_r={(1, 2)}, p_s={(2, 1)}, i_b=2)
        self.assertEqual(evaluate_test("ConsistencyTest", o, ok).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_val).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_self).verdict, "refuted")

    def test_object_cardinalities_0_1_2(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.2.3 Table 3:
        # ObjectMin/Max/ExactCardinality(n OPE CE) counts distinct y in CE^C with (x,y) in OPE^OP.
        o = ont(
            "SubClassOf(:A ObjectMinCardinality(2 :r :B))",
            "SubClassOf(:A ObjectMaxCardinality(2 :r :B))",
            "SubClassOf(:B ObjectExactCardinality(0 :s owl:Thing))",
            "SubClassOf(ObjectOneOf(:a) ObjectExactCardinality(1 :s))",
        )
        ok = make_fof_model(
            3,
            c_A={1},
            c_B={2, 3},
            p_r={(1, 2), (1, 3), (1, 1)},  # (1,1) not in B, so exactly 2 in B
            p_s={(1, 2)},
            i_a=1,
        )
        bad_min = make_fof_model(3, c_A={1}, c_B={2}, p_r={(1, 2), (1, 3)}, p_s={(1, 2)}, i_a=1)
        bad_zero = make_fof_model(3, c_A={1}, c_B={2, 3}, p_r={(1, 2), (1, 3)}, p_s={(1, 2), (2, 1)}, i_a=1)
        bad_unqual = make_fof_model(3, c_A={1}, c_B={2, 3}, p_r={(1, 2), (1, 3)}, p_s={(1, 2), (1, 3)}, i_a=1)
        self.assertEqual(evaluate_test("ConsistencyTest", o, ok).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_min).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_zero).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_unqual).verdict, "refuted")

    def test_equivalent_disjoint_and_disjoint_union(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.3.1 Table 5:
        # EquivalentClasses: equal extensions; DisjointClasses(C1 C2): C1^C cap C2^C = empty
        # (so DisjointClasses(:B :B) forces :B^C = empty);
        # DisjointUnion(C C1 C2): C^C = C1^C cup C2^C AND C1^C cap C2^C = empty.
        o_du = ont("DisjointUnion(:A :B ObjectComplementOf(:B))")
        self.assertEqual(evaluate_test("ConsistencyTest", o_du, make_fof_model(2, c_A={1, 2}, c_B={1})).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o_du, make_fof_model(2, c_A={1}, c_B={1})).verdict, "refuted")

        o_du_overlap = ont("DisjointUnion(:A :B :B)")
        self.assertEqual(evaluate_test("ConsistencyTest", o_du_overlap, make_fof_model(1, c_A=set(), c_B=set())).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o_du_overlap, make_fof_model(1, c_A={1}, c_B={1})).verdict, "refuted")

        o_dc = ont("DisjointClasses(:A :B)", "DisjointClasses(:B :B)")
        self.assertEqual(evaluate_test("ConsistencyTest", o_dc, make_fof_model(2, c_A={1}, c_B=set())).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o_dc, make_fof_model(2, c_A={1}, c_B={2})).verdict, "refuted")


class TestObjectPropertyExpressionsAndAxioms(unittest.TestCase):
    def test_top_bottom_inverse_and_chain(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.2.1 & 2.3.2 Table 6:
        # topObjectProperty = Delta_I x Delta_I, bottomObjectProperty = empty,
        # ObjectInverseOf(R) = {(y,x) | (x,y) in R}, SubObjectPropertyOf(Chain(R1 R2) S) iff R1 o R2 <= S.
        o = ont(
            "SubObjectPropertyOf(:r :s)",
            "SubObjectPropertyOf(ObjectPropertyChain(:r ObjectInverseOf(:r)) :s)",
            "SubObjectPropertyOf(owl:bottomObjectProperty :r)",
            "SubObjectPropertyOf(:s owl:topObjectProperty)",
        )
        ok = make_fof_model(2, p_r={(1, 2)}, p_s={(1, 2), (1, 1)})
        bad_simple = make_fof_model(2, p_r={(1, 2)}, p_s={(1, 1)})
        bad_chain = make_fof_model(2, p_r={(1, 2)}, p_s={(1, 2)})
        self.assertEqual(evaluate_test("ConsistencyTest", o, ok).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_simple).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_chain).verdict, "refuted")

        o_top = ont("SubObjectPropertyOf(owl:topObjectProperty :r)")
        self.assertEqual(evaluate_test("ConsistencyTest", o_top, make_fof_model(2, p_r={(1, 1), (1, 2), (2, 1), (2, 2)})).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o_top, make_fof_model(2, p_r={(1, 1), (1, 2), (2, 1)})).verdict, "refuted")

    def test_equiv_disjoint_inverse_domain_range(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.3.2 Table 6:
        # EquivalentObjectProperties, DisjointObjectProperties, InverseObjectProperties,
        # ObjectPropertyDomain, ObjectPropertyRange.
        o = ont(
            "InverseObjectProperties(:r :s)",
            "DisjointObjectProperties(:r :s)",
            "ObjectPropertyDomain(:r :A)",
            "ObjectPropertyRange(:r :B)",
            "EquivalentObjectProperties(:r ObjectInverseOf(:s))",
        )
        ok = make_fof_model(2, c_A={1}, c_B={2}, p_r={(1, 2)}, p_s={(2, 1)})
        bad_inv = make_fof_model(2, c_A={1}, c_B={2}, p_r={(1, 2)}, p_s=set())
        bad_disj = make_fof_model(2, c_A={1, 2}, c_B={1, 2}, p_r={(1, 2), (2, 1)}, p_s={(2, 1), (1, 2)})
        bad_dom = make_fof_model(2, c_A=set(), c_B={2}, p_r={(1, 2)}, p_s={(2, 1)})
        bad_rng = make_fof_model(2, c_A={1}, c_B=set(), p_r={(1, 2)}, p_s={(2, 1)})
        self.assertEqual(evaluate_test("ConsistencyTest", o, ok).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_inv).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_disj).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_dom).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_rng).verdict, "refuted")

    def test_object_property_characteristics(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.3.2 Table 6:
        # Functional, InverseFunctional, Reflexive, Irreflexive, Symmetric, Asymmetric, Transitive.
        checks = [
            ("FunctionalObjectProperty(:r)", {(1, 2)}, {(1, 1), (1, 2)}),
            ("InverseFunctionalObjectProperty(:r)", {(1, 2)}, {(1, 2), (2, 2)}),
            ("ReflexiveObjectProperty(:r)", {(1, 1), (2, 2)}, {(1, 1)}),
            ("IrreflexiveObjectProperty(:r)", {(1, 2)}, {(1, 1)}),
            ("SymmetricObjectProperty(:r)", {(1, 2), (2, 1)}, {(1, 2)}),
            ("AsymmetricObjectProperty(:r)", {(1, 2)}, {(1, 2), (2, 1)}),
            ("AsymmetricObjectProperty(:r)", set(), {(1, 1)}),
            ("TransitiveObjectProperty(:r)", {(1, 2), (2, 3), (1, 3)}, {(1, 2), (2, 3)}),
        ]
        for ax, good_r, bad_r in checks:
            n = 3 if any(3 in pair for pair in good_r | bad_r) else 2
            with self.subTest(axiom=ax, bad=bad_r):
                o = ont(ax)
                self.assertEqual(evaluate_test("ConsistencyTest", o, make_fof_model(n, p_r=good_r)).verdict, "confirmed")
                self.assertEqual(evaluate_test("ConsistencyTest", o, make_fof_model(n, p_r=bad_r)).verdict, "refuted")


class TestDataRangesAndDataProperties(unittest.TestCase):
    def test_data_ranges_and_datatype_definition(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.2.2 Table 2 & Sec 2.3.4 Table 8:
        # DatatypeDefinition(:dt DR) fixes (:dt)^DT = DR^DT over Delta_D;
        # DataComplementOf is complement in rdfs:Literal (Delta_D), not xsd:integer;
        # DatatypeRestriction(xsd:integer xsd:maxInclusive "0") = Z_{<=0},
        # DatatypeRestriction(xsd:integer xsd:minInclusive "1") = Z_{>=1};
        # DataOneOf, DataIntersectionOf, DataUnionOf.
        o = ont(
            'DatatypeDefinition(:dt DataUnionOf(DataOneOf("0"^^xsd:integer) xsd:string))',
            "DataPropertyRange(:d :dt)",
            "SubClassOf(:A DataSomeValuesFrom(:d DataComplementOf(DataUnionOf(xsd:integer xsd:string))))",
            'SubClassOf(:B DataAllValuesFrom(:d DataIntersectionOf(xsd:integer DatatypeRestriction(xsd:integer xsd:maxInclusive "0"^^xsd:integer))))',
            with_dt=True,
        )
        # 1 is 0, 9 is string "s1", 12 is other literal (not int, not str)
        dt_vals = {1, 9, 10, 11}
        ok = make_tff_model(2, c_A=set(), c_B={2}, dp_d={(1, 9), (2, 1)}, dt_def_dt=dt_vals)
        # Put elem 2 in A with dp_d(2, 1): 1 is int so NOT in complement(int U str) -> refuted
        bad_comp = make_tff_model(2, c_A={2}, c_B={2}, dp_d={(1, 9), (2, 1)}, dt_def_dt=dt_vals)
        # Put elem 1 (in B) with dp_d(1, 5) where 5 is 1 (>=1, not <=0) and also violates :dt range -> refuted
        bad_range = make_tff_model(2, c_A=set(), c_B={2}, dp_d={(2, 5)}, dt_def_dt=dt_vals)
        # Corrupted dt_def_dt claiming elem 5 (=1) is in :dt when DatatypeDefinition says {0} U string -> refuted
        bad_dtdef = make_tff_model(2, c_A=set(), c_B={2}, dp_d={(1, 9), (2, 1)}, dt_def_dt={1, 5, 9, 10, 11})
        self.assertEqual(evaluate_test("ConsistencyTest", o, ok).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_comp).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_range).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_dtdef).verdict, "refuted")

    def test_data_complement_contains_other_literals(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.2.2 Table 2:
        # Delta_D \ (xsd:integer U xsd:string) is non-empty (infinite) in the OWL 2 datatype map.
        o = ont("SubClassOf(owl:Thing DataSomeValuesFrom(:d DataComplementOf(DataUnionOf(xsd:integer xsd:string))))")
        ok = make_tff_model(1, dp_d={(1, 12)})  # 12 is in A_oth
        bad = make_tff_model(1, dp_d={(1, 1), (1, 9)})  # 0 and string only
        self.assertEqual(evaluate_test("ConsistencyTest", o, ok).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad).verdict, "refuted")

    def test_data_has_value_and_cardinalities(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.2.3 Table 3:
        # DataHasValue(:d lt), DataMin/Max/ExactCardinality(n :d DR) over concrete real values.
        o = ont(
            'SubClassOf(:A DataHasValue(:d "1"^^xsd:integer))',
            'SubClassOf(:A DataMinCardinality(2 :d DatatypeRestriction(xsd:integer xsd:minInclusive "1"^^xsd:integer)))',
            'SubClassOf(:A DataMaxCardinality(2 :d xsd:integer))',
            "SubClassOf(:B DataExactCardinality(1 :d xsd:string))",
            "SubClassOf(:B DataMinCardinality(1 :d))",
            "SubClassOf(owl:Thing DataExactCardinality(0 owl:bottomDataProperty xsd:integer))",
            'SubClassOf(owl:Thing DataAllValuesFrom(owl:bottomDataProperty DataOneOf("0"^^xsd:integer)))',
            'SubClassOf(owl:Thing DataHasValue(owl:topDataProperty "0"^^xsd:integer))',
            'SubClassOf(owl:Thing ObjectComplementOf(DataHasValue(owl:bottomDataProperty "0"^^xsd:integer)))',
        )
        # obj 1 (in A) has d -> {5 (=1), 6 (=2)} (2 ints >=1, 2 ints total); obj 2 (in B) has d -> {9 (="s1")}
        ok = make_tff_model(2, c_A={1}, c_B={2}, dp_d={(1, 5), (1, 6), (2, 9)})
        bad_val = make_tff_model(2, c_A={1}, c_B={2}, dp_d={(1, 6), (1, 7), (2, 9)})  # missing literal 1
        bad_max = make_tff_model(2, c_A={1}, c_B={2}, dp_d={(1, 1), (1, 5), (1, 6), (2, 9)})  # 3 ints
        bad_exact = make_tff_model(2, c_A={1}, c_B={2}, dp_d={(1, 5), (1, 6), (2, 9), (2, 10)})  # 2 strings
        self.assertEqual(evaluate_test("ConsistencyTest", o, ok).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_val).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_max).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_exact).verdict, "refuted")

    def test_top_and_bottom_data_property_infinite_semantics(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.2.1 & 2.2.3 & 2.3.3:
        # (owl:topDataProperty)^DP = Delta_I x Delta_D (infinite!), (owl:bottomDataProperty)^DP = empty.
        # Infinite data ranges fail DataMaxCardinality(n owl:topDataProperty DR), while finite DataOneOf succeeds;
        # DataAllValuesFrom(owl:topDataProperty DR) holds iff DR^DT = Delta_D;
        # FunctionalDataProperty(owl:topDataProperty) is always false;
        # SubDataPropertyOf(owl:topDataProperty :d) is false for finite :d.
        m = make_tff_model(1, dp_d={(1, j) for j in range(1, 15)})
        self.assertEqual(
            evaluate_test("ConsistencyTest", ont('SubClassOf(owl:Thing DataMaxCardinality(2 owl:topDataProperty DataOneOf("0"^^xsd:integer "1"^^xsd:integer)))'), m).verdict,
            "confirmed",
        )
        self.assertEqual(
            evaluate_test("ConsistencyTest", ont("SubClassOf(owl:Thing DataMaxCardinality(2 owl:topDataProperty xsd:string))"), m).verdict,
            "refuted",
        )
        self.assertEqual(
            evaluate_test("ConsistencyTest", ont("SubClassOf(owl:Thing DataAllValuesFrom(owl:topDataProperty rdfs:Literal))"), m).verdict,
            "confirmed",
        )
        self.assertEqual(
            evaluate_test("ConsistencyTest", ont("SubClassOf(owl:Thing DataAllValuesFrom(owl:topDataProperty DataUnionOf(xsd:integer xsd:string)))"), m).verdict,
            "refuted",
        )
        self.assertEqual(
            evaluate_test("ConsistencyTest", ont("FunctionalDataProperty(owl:topDataProperty)"), m).verdict,
            "refuted",
        )
        self.assertEqual(
            evaluate_test("ConsistencyTest", ont("SubDataPropertyOf(owl:topDataProperty :d)"), m).verdict,
            "refuted",
        )
        self.assertEqual(
            evaluate_test(
                "ConsistencyTest",
                ont(
                    'DatatypeDefinition(:dt DataComplementOf(DataOneOf("0"^^xsd:integer)))',
                    "SubClassOf(owl:Thing DataMaxCardinality(2 owl:topDataProperty :dt))",
                    with_dt=True,
                ),
                make_tff_model(1, dp_d=set(), dt_def_dt=set(range(2, 15))),
            ).verdict,
            "refuted",
        )
        self.assertEqual(
            evaluate_test("ConsistencyTest", ont("SubDataPropertyOf(:d owl:topDataProperty)", "SubDataPropertyOf(owl:bottomDataProperty :d)", "FunctionalDataProperty(owl:bottomDataProperty)"), m).verdict,
            "confirmed",
        )

    def test_data_property_axioms(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.3.3 Table 7:
        # SubDataPropertyOf, EquivalentDataProperties, DisjointDataProperties,
        # DataPropertyDomain, DataPropertyRange, FunctionalDataProperty.
        o = ont(
            "DataPropertyDomain(:d :A)",
            "DataPropertyRange(:d xsd:integer)",
            "FunctionalDataProperty(:d)",
        )
        ok = make_tff_model(2, c_A={1}, dp_d={(1, 1)})
        bad_dom = make_tff_model(2, c_A=set(), dp_d={(1, 1)})
        bad_rng = make_tff_model(2, c_A={1}, dp_d={(1, 9)})
        bad_fun = make_tff_model(2, c_A={1}, dp_d={(1, 1), (1, 2)})
        self.assertEqual(evaluate_test("ConsistencyTest", o, ok).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_dom).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_rng).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_fun).verdict, "refuted")

        o_eq_bot = ont("EquivalentDataProperties(:d owl:bottomDataProperty)")
        self.assertEqual(evaluate_test("ConsistencyTest", o_eq_bot, make_tff_model(1, dp_d=set())).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o_eq_bot, make_tff_model(1, dp_d={(1, 1)})).verdict, "refuted")

        o_disj = ont("DisjointDataProperties(:d owl:topDataProperty)")
        self.assertEqual(evaluate_test("ConsistencyTest", o_disj, make_tff_model(1, dp_d=set())).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o_disj, make_tff_model(1, dp_d={(1, 1)})).verdict, "refuted")


class TestKeysAndAssertions(unittest.TestCase):
    def test_haskey_binds_named_individuals_only(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics (2nd Ed.) Sec 2.2 & Sec 2.3.5 Table 9 (Keys):
        # HasKey(CE (OPEs) (DPEs)) applies ONLY when x, y AND every object-key target z_i
        # are in NAMED (= {a^I | a in V_I}), ignoring any auxiliary printed 'named' predicate.
        o = ont("HasKey(:A (:r) ())")
        # 1. Unnamed elements 2 and 3 in A share named target 1 (a=b=1) -> confirmed even if printed named={1,2,3}.
        ok_unnamed_xy = make_fof_model(3, c_A={2, 3}, p_r={(2, 1), (3, 1)}, i_a=1, i_b=1, named={1, 2, 3})
        # 2. Distinct named a=1, b=2 in A share ONLY an UNNAMED target 3 -> confirmed (z_i not in NAMED!).
        ok_unnamed_z = make_fof_model(3, c_A={1, 2}, p_r={(1, 3), (2, 3)}, i_a=1, i_b=2, named={1, 2})
        # 3. Distinct named a=1, b=2 in A share NAMED target 1 (=a) -> refuted even if printed named=empty!
        bad_named_xyz = make_fof_model(3, c_A={1, 2}, p_r={(1, 1), (2, 1)}, i_a=1, i_b=2, named=set())
        self.assertEqual(evaluate_test("ConsistencyTest", o, ok_unnamed_xy).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o, ok_unnamed_z).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o, bad_named_xyz).verdict, "refuted")

    def test_haskey_empty_and_data_key(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.3.5 Table 9:
        # HasKey(CE () ()) forces at most one named individual in CE^C;
        # HasKey(CE (OPE) (:d)) forces equality when both an OPE-target and a :d-value are shared.
        o_empty = ont("HasKey(:A () ())")
        self.assertEqual(evaluate_test("ConsistencyTest", o_empty, make_fof_model(2, c_A={1}, i_a=1, i_b=2)).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o_empty, make_fof_model(2, c_A={1, 2}, i_a=1, i_b=2)).verdict, "refuted")

        o_data = ont("HasKey(:A (:r) (:d))")
        # a=1, b=2 share r->1 but have DIFFERENT d-values (1 vs 2) -> confirmed
        ok_diff_d = make_tff_model(2, c_A={1, 2}, p_r={(1, 1), (2, 1)}, dp_d={(1, 1), (2, 2)}, i_a=1, i_b=2)
        # a=1, b=2 share BOTH r->1 AND d->1 -> refuted
        bad_same_d = make_tff_model(2, c_A={1, 2}, p_r={(1, 1), (2, 1)}, dp_d={(1, 1), (2, 1)}, i_a=1, i_b=2)
        self.assertEqual(evaluate_test("ConsistencyTest", o_data, ok_diff_d).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o_data, bad_same_d).verdict, "refuted")

    def test_assertions(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.3.6 Table 10:
        # SameIndividual, DifferentIndividuals, ClassAssertion,
        # ObjectPropertyAssertion, NegativeObjectPropertyAssertion,
        # DataPropertyAssertion, NegativeDataPropertyAssertion.
        o = ont(
            "DifferentIndividuals(:a :b)",
            "ClassAssertion(:A :a)",
            "ObjectPropertyAssertion(:r :a :b)",
            "NegativeObjectPropertyAssertion(:s :a :b)",
            'DataPropertyAssertion(:d :a "0"^^xsd:integer)',
            'NegativeDataPropertyAssertion(:d :b "1"^^xsd:integer)',
        )
        ok = make_tff_model(2, c_A={1}, p_r={(1, 2)}, p_s=set(), dp_d={(1, 1)}, i_a=1, i_b=2)
        self.assertEqual(evaluate_test("ConsistencyTest", o, ok).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o, make_tff_model(2, c_A={1}, p_r={(1, 2)}, p_s=set(), dp_d={(1, 1)}, i_a=1, i_b=1)).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, make_tff_model(2, c_A=set(), p_r={(1, 2)}, p_s=set(), dp_d={(1, 1)}, i_a=1, i_b=2)).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, make_tff_model(2, c_A={1}, p_r=set(), p_s=set(), dp_d={(1, 1)}, i_a=1, i_b=2)).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, make_tff_model(2, c_A={1}, p_r={(1, 2)}, p_s={(1, 2)}, dp_d={(1, 1)}, i_a=1, i_b=2)).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, make_tff_model(2, c_A={1}, p_r={(1, 2)}, p_s=set(), dp_d=set(), i_a=1, i_b=2)).verdict, "refuted")
        self.assertEqual(evaluate_test("ConsistencyTest", o, make_tff_model(2, c_A={1}, p_r={(1, 2)}, p_s=set(), dp_d={(1, 1), (2, 5)}, i_a=1, i_b=2)).verdict, "refuted")

        o_same = ont("SameIndividual(:a :b)")
        self.assertEqual(evaluate_test("ConsistencyTest", o_same, make_fof_model(2, i_a=1, i_b=1)).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o_same, make_fof_model(2, i_a=1, i_b=2)).verdict, "refuted")


class TestNonEntailmentAndFailureModes(unittest.TestCase):
    def test_negative_entailment_requires_false_conclusion(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.5 (Entailment):
        # A model confirms NegativeEntailmentTest(O_P, O_C) iff I |= O_P and NOT (I |= O_C).
        o = ont("SubClassOf(:A :B)")
        c = conc("SubClassOf(:B :A)")
        ok = make_fof_model(2, c_A={1}, c_B={1, 2})  # B <= A is false (2 in B \ A)
        bad_conc_true = make_fof_model(2, c_A={1}, c_B={1})  # B <= A is true
        bad_prem_false = make_fof_model(2, c_A={1}, c_B={2})  # A <= B is false
        self.assertEqual(evaluate_test("NegativeEntailmentTest", o, ok, c).verdict, "confirmed")
        self.assertEqual(evaluate_test("NegativeEntailmentTest", o, bad_conc_true, c).verdict, "refuted")
        self.assertEqual(evaluate_test("NegativeEntailmentTest", o, bad_prem_false, c).verdict, "refuted")

    def test_realization_rejects_inconsistent_datatype_map(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.1 (Datatype Maps):
        # 0 != 1, xsd:integer cap xsd:string = empty, Z = Z_{<=0} cup Z_{>=1} (disjoint).
        o = ont('DataPropertyAssertion(:d :a "0"^^xsd:integer)')
        # lit_int_0 == lit_int_1
        m_eq_lits = make_tff_model(1, dp_d={(1, 1)}, lit_0=1, lit_1=1)
        # elem 2 in both integer and string
        m_int_str = make_tff_model(1, dp_d={(1, 1)}, dt_str={2, 9, 10, 11})
        # elem 2 in both le0 and ge1
        m_le0_ge1 = make_tff_model(1, dp_d={(1, 1)}, dt_ge1={2, 5, 6, 7, 8})
        # elem 2 in integer but in neither le0 nor ge1
        m_int_gap = make_tff_model(1, dp_d={(1, 1)}, dt_int={1, 2, 3, 4, 5, 6, 7, 8}, dt_le0={1, 3, 4}, dt_ge1={5, 6, 7, 8})
        for label, bad_m in [
            ("lit_0==lit_1", m_eq_lits),
            ("int_and_str", m_int_str),
            ("le0_and_ge1", m_le0_ge1),
            ("int_gap", m_int_gap),
        ]:
            with self.subTest(case=label):
                self.assertEqual(evaluate_test("ConsistencyTest", o, bad_m).verdict, "refuted")

    def test_cannot_evaluate_on_missing_model_or_unknown_construct(self) -> None:
        # Spec: Evaluator contract: missing FiniteModel block or unsupported OWL syntax
        # must report cannot_evaluate rather than silently passing or skipping.
        o = ont("SubClassOf(:A :B)")
        self.assertEqual(evaluate_test("ConsistencyTest", o, make_fof_model(1, c_A={1}, c_B={1})).verdict, "confirmed")
        self.assertEqual(evaluate_test("ConsistencyTest", o, "% SZS status Satisfiable\n").verdict, "cannot_evaluate")
        o_unknown = ont("SubClassOf(:A SomeFutureConstruct(:r :B))")
        self.assertEqual(evaluate_test("ConsistencyTest", o_unknown, make_fof_model(1, c_A={1}, c_B={1})).verdict, "cannot_evaluate")

    def test_rejects_trailing_syntax_after_ontology(self) -> None:
        # Spec: OWL 2 Functional-Style Syntax ontologyDocument grammar:
        # the entire OWL text must be consumed; trailing tokens or a second
        # Ontology(...) after the first Ontology(...) must return cannot_evaluate.
        m = make_fof_model(1, c_A={1}, c_B=set())
        self.assertEqual(evaluate_test("ConsistencyTest", ont() + "UnknownAxiom(:A)", m).verdict, "cannot_evaluate")
        self.assertEqual(
            evaluate_test("ConsistencyTest", ont() + "Ontology(SubClassOf(owl:Thing owl:Nothing))", m).verdict,
            "cannot_evaluate",
        )

    def test_rejects_unsupported_axiom_without_short_circuit(self) -> None:
        # Spec: Fail-closed support check: every axiom in premise and non-conclusion
        # must be validated for support before any axiom is evaluated; an unsupported
        # axiom or expression anywhere must return cannot_evaluate regardless of
        # whether another axiom evaluates to false.
        m = make_fof_model(1, c_A={1}, c_B=set())
        self.assertEqual(
            evaluate_test(
                "NegativeEntailmentTest",
                ont(),
                m,
                conc("SubClassOf(owl:Thing owl:Nothing)", "UnknownAxiom(:A)"),
            ).verdict,
            "cannot_evaluate",
        )
        self.assertEqual(
            evaluate_test(
                "ConsistencyTest",
                ont("SubClassOf(:A :B)", "UnknownAxiom(:A)"),
                m,
            ).verdict,
            "cannot_evaluate",
        )
        self.assertEqual(
            evaluate_test(
                "NegativeEntailmentTest",
                ont("SubClassOf(:A :B)"),
                m,
                conc("UnknownAxiom(:A)"),
            ).verdict,
            "cannot_evaluate",
        )
        self.assertEqual(
            evaluate_test(
                "ConsistencyTest",
                ont("EquivalentClasses(:A :B SomeUnknownExpr(:r))"),
                m,
            ).verdict,
            "cannot_evaluate",
        )

    def test_validates_tff_model_formulas_whole(self) -> None:
        # Spec: Strict whole-formula validation of printed TFF FiniteModel blocks:
        # finite_domain_<sort>, distinct_domain_<sort>, constant definitions, and
        # predicate tables must match their complete expected grammar, not merely
        # contain matching substrings.
        m1 = make_fof_model(1, c_A={1}, c_B=set())
        m2 = make_fof_model(2, c_A={1}, c_B=set())
        bad_dom_nonclosing = m1.replace("X = 'fmb_$i_1'", "X != 'fmb_$i_1' | X = 'fmb_$i_1'")
        bad_dom_var = m1.replace("! [X:$i] : ( X = 'fmb_$i_1' )", "! [Y:$i] : ( X = 'fmb_$i_1' )")
        bad_distinct = m2.replace(
            "'fmb_$i_1' != 'fmb_$i_2'",
            "'fmb_$i_1' = 'fmb_$i_2' | 'fmb_$i_1' != 'fmb_$i_2'",
        )
        bad_pred_empty_conj = m1.replace("c_A('fmb_$i_1')", "c_A('fmb_$i_1') & ")
        quoted_x = m1.replace("'fmb_$i_1'", "'X'")
        self.assertEqual(
            evaluate_test("ConsistencyTest", ont("ClassAssertion(:A :a)"), quoted_x).verdict,
            "confirmed",
        )
        bad_dom_tautology = quoted_x.replace("X = 'X'", "X = X")
        bad_const_var = quoted_x.replace("i_a = 'X'", "i_a = X")
        bad_pred_var = quoted_x.replace("c_A('X')", "c_A(X)")
        for label, bad_m in [
            ("nonclosing_domain", bad_dom_nonclosing),
            ("mismatched_var", bad_dom_var),
            ("tautological_domain_var", bad_dom_tautology),
            ("unquoted_var_const_def", bad_const_var),
            ("unquoted_var_pred_arg", bad_pred_var),
            ("malformed_distinct", bad_distinct),
            ("empty_pred_conjunct", bad_pred_empty_conj),
        ]:
            with self.subTest(case=label):
                self.assertEqual(
                    evaluate_test("ConsistencyTest", ont("ClassAssertion(:A :a)"), bad_m).verdict,
                    "cannot_evaluate",
                )

    def test_datatype_definition_in_non_conclusion_checks_equality(self) -> None:
        # Spec: W3C OWL 2 Direct Semantics Sec 2.3.4 Table 8 (Datatype Definitions):
        # DatatypeDefinition(DT DR) is satisfied iff (DT)^DT = (DR)^DT, in both
        # premise and non-conclusion ontologies.
        m = make_fof_model(1, c_A={1}, c_B=set())
        prem = ont("DatatypeDefinition(:dt xsd:integer)", with_dt=True)
        # xsd:integer != xsd:string -> non-conclusion is false -> confirmed
        self.assertEqual(
            evaluate_test(
                "NegativeEntailmentTest",
                prem,
                m,
                conc("DatatypeDefinition(:dt xsd:string)"),
            ).verdict,
            "confirmed",
        )
        # xsd:integer == (<=0 U >=1) -> non-conclusion is true -> refuted
        self.assertEqual(
            evaluate_test(
                "NegativeEntailmentTest",
                prem,
                m,
                conc(
                    'DatatypeDefinition(:dt DataUnionOf(DatatypeRestriction(xsd:integer xsd:maxInclusive "0"^^xsd:integer) DatatypeRestriction(xsd:integer xsd:minInclusive "1"^^xsd:integer)))'
                ),
            ).verdict,
            "refuted",
        )


if __name__ == "__main__":
    unittest.main()
