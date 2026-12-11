#!/usr/bin/env python3
"""Unit tests for the OWL 2 Functional-Style Syntax -> TPTP translator."""

from __future__ import annotations

import pathlib
import sys
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import owl_to_tptp as tr


def wrap_ontology(body: str) -> str:
    return (
        "Prefix(:=<http://example.org/t#>)\n"
        "Prefix(owl:=<http://www.w3.org/2002/07/owl#>)\n"
        "Prefix(rdfs:=<http://www.w3.org/2000/01/rdf-schema#>)\n"
        "Prefix(xsd:=<http://www.w3.org/2001/XMLSchema#>)\n"
        "Ontology(<http://example.org/t>\n"
        "  Declaration(Class(:A)) Declaration(Class(:B))\n"
        "  Declaration(ObjectProperty(:r)) Declaration(ObjectProperty(:s))\n"
        "  Declaration(DataProperty(:d))\n"
        "  Declaration(NamedIndividual(:a)) Declaration(NamedIndividual(:b))\n"
        f"  {body}\n"
        ")\n"
    )


UNIT_ONTOLOGIES: list[tuple[str, str, str, str]] = [
    (
        "unit_key_named_merge",
        "fof",
        "c1100001010",
        "HasKey(owl:Thing (owl:topObjectProperty) ()) ClassAssertion(:A :a)",
    ),
    (
        "unit_key_anon_z_no_merge",
        "fof",
        "c1100000000",
        "HasKey(owl:Thing (:r) ()) SubClassOf(:B ObjectHasValue(ObjectInverseOf(:s) :a)) "
        "ClassAssertion(ObjectMaxCardinality(1 :s :B) :a) DisjointClasses(:B ObjectOneOf(:a :b)) "
        "ClassAssertion(ObjectSomeValuesFrom(:r :B) :a) ClassAssertion(ObjectSomeValuesFrom(:r :B) :b) "
        "DifferentIndividuals(:a :b)",
    ),
    (
        "unit_key_named_z_merges",
        "fof",
        "i",
        "HasKey(owl:Thing (:r) ()) SubClassOf(:B ObjectHasValue(ObjectInverseOf(:s) :a)) "
        "ClassAssertion(ObjectMaxCardinality(1 :s :B) :a) SubClassOf(:B ObjectOneOf(:a :b)) "
        "ClassAssertion(ObjectSomeValuesFrom(:r :B) :a) ClassAssertion(ObjectSomeValuesFrom(:r :B) :b) "
        "DifferentIndividuals(:a :b)",
    ),
    (
        "unit_top_entails",
        "fof",
        "c1101101010",
        "SubClassOf(ObjectHasValue(owl:topObjectProperty :a) :A)",
    ),
    (
        "unit_top_neg_unsat",
        "fof",
        "i",
        "NegativeObjectPropertyAssertion(owl:topObjectProperty :a :b)",
    ),
    (
        "unit_bot_obj_unsat",
        "fof",
        "i",
        "ClassAssertion(ObjectSomeValuesFrom(owl:bottomObjectProperty owl:Thing) :a)",
    ),
    (
        "unit_bot_dat_unsat",
        "tff",
        "i",
        'DataPropertyAssertion(owl:bottomDataProperty :a "0"^^xsd:integer)',
    ),
    (
        "unit_bot_dat_vacuous",
        "tff",
        "c1100000000",
        "SubClassOf(owl:Thing DataAllValuesFrom(owl:bottomDataProperty DataComplementOf(rdfs:Literal)))",
    ),
    (
        "unit_dat_distinct_01",
        "tff",
        "i",
        'FunctionalDataProperty(:d) DataPropertyAssertion(:d :a "0"^^xsd:integer) '
        'DataPropertyAssertion(:d :a "1"^^xsd:integer)',
    ),
    (
        "unit_dat_disj_int_str",
        "tff",
        "i",
        'DataPropertyRange(:d xsd:string) DataPropertyAssertion(:d :a "0"^^xsd:integer)',
    ),
    (
        "unit_dat_facet_gap",
        "tff",
        "i",
        "DataPropertyRange(:d xsd:integer) "
        'DataPropertyRange(:d DataComplementOf(DatatypeRestriction(xsd:integer xsd:minInclusive "1"^^xsd:integer))) '
        'DataPropertyRange(:d DataComplementOf(DatatypeRestriction(xsd:integer xsd:maxInclusive "0"^^xsd:integer))) '
        "ClassAssertion(DataSomeValuesFrom(:d rdfs:Literal) :a)",
    ),
    (
        "unit_dat_open_int",
        "tff",
        "c1100000000",
        'ClassAssertion(DataMinCardinality(2 :d DataIntersectionOf(xsd:integer DataComplementOf(DataOneOf("0"^^xsd:integer "1"^^xsd:integer)))) :a)',
    ),
]


class TestOwlToTptp(unittest.TestCase):
    def test_twelve_unit_ontologies_translate_with_expected_sort_mode(self) -> None:
        for name, expected_fmt, _expected_code, body in UNIT_ONTOLOGIES:
            with self.subTest(case=name):
                text, fmt = tr.translate(wrap_ontology(body), "consistency")
                self.assertEqual(fmt, expected_fmt)
                self.assertIn(f"% Format: {expected_fmt}", text)
                self.assertIn(f"{expected_fmt}(ax_1, axiom,", text)

    def test_haskey_emits_named_predicate_and_named_object_key_guard(self) -> None:
        text, fmt = tr.translate(
            wrap_ontology("HasKey(owl:Thing (:r) ()) ClassAssertion(:A :a)"),
            "consistency",
        )
        self.assertEqual(fmt, "fof")
        self.assertIn("fof(named_def, axiom,", text)
        self.assertIn("(X = i_a)", text)
        self.assertIn("(X = i_b)", text)
        self.assertIn("named(Z3)", text)

    def test_data_ontologies_emit_disjoint_integer_string_and_literal_axioms(self) -> None:
        text, fmt = tr.translate(
            wrap_ontology('DataPropertyRange(:d xsd:string) DataPropertyAssertion(:d :a "0"^^xsd:integer)'),
            "consistency",
        )
        self.assertEqual(fmt, "tff")
        self.assertIn("dt_int", text)
        self.assertIn("dt_str", text)
        self.assertIn("lit_int_0", text)

    def test_entailment_questions_emit_negated_query_formula(self) -> None:
        doc = wrap_ontology("SubClassOf(owl:Thing :A)")
        for q in ("A_sat", "B_sat", "A_sub_B", "B_sub_A", "T_sub_A", "T_sub_B", "a_in_A", "a_in_B", "b_in_A", "b_in_B"):
            with self.subTest(question=q):
                text, fmt = tr.translate(doc, q)
                self.assertEqual(fmt, "fof")
                self.assertIn("fof(query, axiom,", text)

    def test_matches_shipped_evidence_problem_file(self) -> None:
        repo_root = pathlib.Path(__file__).resolve().parents[2]
        manifest = repo_root / "manifests" / "gold-counterexample.ofn"
        shipped_p = repo_root / "evidence" / "counterexample" / "w0048" / "B_sub_A.p"
        if not (manifest.is_file() and shipped_p.is_file()):
            self.skipTest("shipped manifest/evidence files not present")
        sys.path.insert(0, str(repo_root / "src" / "runsuite"))
        import run_suite  # type: ignore

        premise = None
        for mt in run_suite.parse_manifest_python(manifest):
            if mt.test_id == "ce-w0048-B_sub_A":
                premise = mt.premise_ofn
                break
        self.assertIsNotNone(premise, "ce-w0048-B_sub_A not found in manifest")
        generated, fmt = tr.translate(premise, "B_sub_A")
        self.assertEqual(fmt, "fof")
        self.assertEqual(generated, shipped_p.read_text(encoding="utf-8"))


if __name__ == "__main__":
    unittest.main()
