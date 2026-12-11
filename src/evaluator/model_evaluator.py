# SPDX-License-Identifier: MIT OR Apache-2.0
"""Independent OWL 2 Direct Semantics evaluator for printed finite models.

Reads OWL 2 Functional-Style Syntax premise/non-conclusion ontologies from a
W3C conformance test manifest and a printed TPTP TFF finite model, constructs a
concrete OWL 2 Direct Semantics interpretation over the infinite datatype domain
rdfs:Literal, and checks whether the premise is satisfied (and the
non-conclusion falsified for negative entailment tests).

Note on the built-in ``mutate`` subcommand: its edit proposer uses this
module's own evaluation routines to choose which single ground fact to change,
so it is a sanity check of the evaluator, not an independent validation.

Python 3.11+ standard library only.
"""

from __future__ import annotations

import argparse
import collections
import dataclasses
import os
import pathlib
import random
import re
import sys
import time
from typing import Any, Iterator

# ---------------------------------------------------------------------------
# Exceptions & result types
# ---------------------------------------------------------------------------


class CannotEvaluateError(Exception):
    """Raised when an input falls outside the evaluator's decidable fragment."""

    def __init__(self, group: str, detail: str = "") -> None:
        self.group = group
        self.detail = detail
        super().__init__(f"{group}: {detail}" if detail else group)


class RefutedError(Exception):
    """Raised when the printed structure fails OWL 2 Direct Semantics."""

    def __init__(self, group: str, detail: str = "") -> None:
        self.group = group
        self.detail = detail
        super().__init__(f"{group}: {detail}" if detail else group)


@dataclasses.dataclass(frozen=True)
class EvaluationResult:
    verdict: str  # "confirmed", "refuted", or "cannot_evaluate"
    reason: str
    interpretation: OWLInterpretation | None = None


# ---------------------------------------------------------------------------
# OWL 2 Functional-Style Syntax parser
# ---------------------------------------------------------------------------

_OFN_TOKEN_RE = re.compile(
    r'"(?:\\.|[^"\\])*"\^\^[^\s()]+|"(?:\\.|[^"\\])*"@[A-Za-z0-9-]+|"(?:\\.|[^"\\])*"|<[^>]*>|[()]|[^\s()]+'
)


@dataclasses.dataclass(frozen=True)
class OFNNode:
    head: str
    args: tuple[Any, ...]


@dataclasses.dataclass(frozen=True)
class ParsedOntology:
    iri: str
    classes: frozenset[str]
    obj_props: frozenset[str]
    data_props: frozenset[str]
    named_individuals: frozenset[str]
    datatypes: frozenset[str]
    datatype_defs: dict[str, Any]
    axioms: tuple[OFNNode, ...]
    raw_text: str


def _parse_ofn_list(tokens: list[str], pos: int) -> tuple[list[Any], int]:
    items: list[Any] = []
    n = len(tokens)
    while pos < n:
        tok = tokens[pos]
        if tok == ")":
            return items, pos + 1
        if tok == "(":
            sub, pos = _parse_ofn_list(tokens, pos + 1)
            items.append(sub)
        elif tok.isalpha() and pos + 1 < n and tokens[pos + 1] == "(":
            sub, pos = _parse_ofn_list(tokens, pos + 2)
            items.append(OFNNode(tok, tuple(sub)))
        else:
            items.append(tok)
            pos += 1
    raise CannotEvaluateError("ofn_parse_error", "unclosed parenthesis")


def _strip_leading_annotations(args: tuple[Any, ...]) -> tuple[Any, ...]:
    idx = 0
    while idx < len(args) and isinstance(args[idx], OFNNode) and args[idx].head == "Annotation":
        idx += 1
    return args[idx:]


def _collect_individuals(node: Any, out: set[str]) -> None:
    if isinstance(node, OFNNode):
        h, a = node.head, _strip_leading_annotations(node.args)
        if h in ("ObjectOneOf", "SameIndividual", "DifferentIndividuals"):
            for item in a:
                if isinstance(item, str):
                    out.add(item)
        elif h in ("ObjectHasValue", "ClassAssertion") and len(a) >= 2:
            if isinstance(a[1], str):
                out.add(a[1])
            _collect_individuals(a[0], out)
        elif h in ("ObjectPropertyAssertion", "NegativeObjectPropertyAssertion") and len(a) >= 3:
            if isinstance(a[1], str):
                out.add(a[1])
            if isinstance(a[2], str):
                out.add(a[2])
        elif h in ("DataPropertyAssertion", "NegativeDataPropertyAssertion") and len(a) >= 2:
            if isinstance(a[1], str):
                out.add(a[1])
        else:
            for item in a:
                _collect_individuals(item, out)
    elif isinstance(node, list):
        for item in node:
            _collect_individuals(item, out)


def parse_ofn_ontology(text: str) -> ParsedOntology:
    tokens = _OFN_TOKEN_RE.findall(text)
    pos = 0
    n = len(tokens)
    ont_node: OFNNode | None = None
    while pos < n:
        tok = tokens[pos]
        if tok.isalpha() and pos + 1 < n and tokens[pos + 1] == "(":
            sub, pos = _parse_ofn_list(tokens, pos + 2)
            node = OFNNode(tok, tuple(sub))
            if tok == "Prefix":
                continue
            if tok == "Ontology":
                ont_node = node
                if pos != n:
                    raise CannotEvaluateError(
                        "ofn_parse_error",
                        f"trailing tokens after Ontology: {tokens[pos]}",
                    )
                break
            raise CannotEvaluateError("ofn_parse_error", f"unexpected top-level {tok}")
        else:
            raise CannotEvaluateError("ofn_parse_error", f"unexpected token {tok}")
    if ont_node is None:
        raise CannotEvaluateError("ofn_parse_error", "missing Ontology(...) block")

    body = list(ont_node.args)
    idx = 0
    iri = ""
    if idx < len(body) and isinstance(body[idx], str) and body[idx].startswith("<"):
        iri = body[idx]
        idx += 1
        if idx < len(body) and isinstance(body[idx], str) and body[idx].startswith("<"):
            idx += 1  # optional version IRI

    classes: set[str] = set()
    obj_props: set[str] = set()
    data_props: set[str] = set()
    named_inds: set[str] = set()
    datatypes: set[str] = set()
    dt_defs: dict[str, Any] = {}
    axioms: list[OFNNode] = []

    for item in body[idx:]:
        if not isinstance(item, OFNNode):
            raise CannotEvaluateError("ofn_parse_error", f"unexpected ontology item {item!r}")
        if item.head == "Annotation":
            continue
        if item.head == "Declaration":
            d_args = _strip_leading_annotations(item.args)
            if len(d_args) != 1 or not isinstance(d_args[0], OFNNode) or len(d_args[0].args) != 1:
                raise CannotEvaluateError("ofn_parse_error", f"malformed Declaration {item!r}")
            kind, ent = d_args[0].head, d_args[0].args[0]
            if kind == "Class":
                classes.add(ent)
            elif kind == "ObjectProperty":
                obj_props.add(ent)
            elif kind == "DataProperty":
                data_props.add(ent)
            elif kind == "NamedIndividual":
                named_inds.add(ent)
            elif kind == "Datatype":
                datatypes.add(ent)
            elif kind == "AnnotationProperty":
                continue
            else:
                raise CannotEvaluateError("ofn_parse_error", f"unknown Declaration kind {kind}")
            continue
        if item.head == "DatatypeDefinition":
            d_args = _strip_leading_annotations(item.args)
            if len(d_args) != 2 or not isinstance(d_args[0], str):
                raise CannotEvaluateError("ofn_parse_error", f"malformed DatatypeDefinition {item!r}")
            dt_name, dr_expr = d_args
            if dt_name in dt_defs:
                raise CannotEvaluateError("multiple_datatype_definitions", dt_name)
            dt_defs[dt_name] = dr_expr
            axioms.append(item)
            continue
        _collect_individuals(item, named_inds)
        axioms.append(item)

    return ParsedOntology(
        iri=iri,
        classes=frozenset(classes),
        obj_props=frozenset(obj_props),
        data_props=frozenset(data_props),
        named_individuals=frozenset(named_inds),
        datatypes=frozenset(datatypes),
        datatype_defs=dt_defs,
        axioms=tuple(axioms),
        raw_text=text,
    )


def format_ofn_node(node: Any) -> str:
    if isinstance(node, OFNNode):
        return f"{node.head}({' '.join(format_ofn_node(a) for a in node.args)})"
    if isinstance(node, list):
        return f"({' '.join(format_ofn_node(a) for a in node)})"
    return str(node)


# ---------------------------------------------------------------------------
# Real OWL 2 Datatype Map & Exact Atom Partition of Delta_D
# ---------------------------------------------------------------------------


@dataclasses.dataclass(frozen=True)
class DataValue:
    """A concrete value in the OWL 2 Direct Semantics datatype domain Delta_D.

    kind == "int":   xsd:integer value (Python int)
    kind == "str":   xsd:string value (Python str)
    kind == "other": rdf:PlainLiteral with language tag "en" ("v<k>"@en),
                     in rdfs:Literal and disjoint from xsd:integer & xsd:string.
    """

    kind: str
    value: int | str

    def format_owl(self) -> str:
        if self.kind == "int":
            return f'"{self.value}"^^xsd:integer'
        if self.kind == "str":
            esc = str(self.value).replace("\\", "\\\\").replace('"', '\\"')
            return f'"{esc}"^^xsd:string'
        return f'"v{self.value}"@en'


_TYPED_LIT_RE = re.compile(r'^"((?:\\.|[^"\\])*)"\^\^([^\s()]+)$')


def parse_owl_literal(tok: str) -> DataValue:
    m = _TYPED_LIT_RE.match(tok)
    if not m:
        raise CannotEvaluateError("unsupported_literal", tok)
    lex, dt = m.group(1), m.group(2)
    lex = re.sub(r"\\(.)", r"\1", lex)
    if dt == "xsd:integer":
        try:
            return DataValue("int", int(lex))
        except ValueError as exc:
            raise CannotEvaluateError("invalid_integer_literal", tok) from exc
    if dt == "xsd:string":
        return DataValue("str", lex)
    raise CannotEvaluateError("unsupported_literal_datatype", tok)


@dataclasses.dataclass(frozen=True)
class DataAtom:
    atom_id: int
    kind: str  # "int_interval", "str_single", "str_rest", "other"
    lo: int | None = None  # inclusive; None = -inf
    hi: int | None = None  # inclusive; None = +inf
    str_val: str | None = None

    @property
    def size(self) -> int | None:
        """Exact cardinality in N U {inf}, where None denotes infinity."""
        if self.kind == "int_interval":
            if self.lo is None or self.hi is None:
                return None
            return self.hi - self.lo + 1
        if self.kind == "str_single":
            return 1
        return None  # str_rest and other are infinite


class DatatypeSystem:
    """Exact Boolean algebra of subsets of the infinite OWL 2 domain Delta_D."""

    def __init__(self, int_points: set[int], str_values: set[str], dt_defs: dict[str, Any]) -> None:
        self._dt_defs = dt_defs
        atoms: list[DataAtom] = []
        pts = sorted(int_points | {0, 1})
        # Partition Z into (-inf, pts[0]-1], {pts[0]}, [pts[0]+1, pts[1]-1], ..., [pts[-1]+1, +inf)
        atoms.append(DataAtom(len(atoms), "int_interval", None, pts[0] - 1))
        for i, p in enumerate(pts):
            atoms.append(DataAtom(len(atoms), "int_interval", p, p))
            if i + 1 < len(pts) and pts[i + 1] > p + 1:
                atoms.append(DataAtom(len(atoms), "int_interval", p + 1, pts[i + 1] - 1))
        atoms.append(DataAtom(len(atoms), "int_interval", pts[-1] + 1, None))
        for sv in sorted(str_values):
            atoms.append(DataAtom(len(atoms), "str_single", str_val=sv))
        atoms.append(DataAtom(len(atoms), "str_rest"))
        atoms.append(DataAtom(len(atoms), "other"))

        self.atoms: tuple[DataAtom, ...] = tuple(atoms)
        self.all_atoms: frozenset[int] = frozenset(a.atom_id for a in atoms)
        self.int_atoms: frozenset[int] = frozenset(a.atom_id for a in atoms if a.kind == "int_interval")
        self.str_atoms: frozenset[int] = frozenset(a.atom_id for a in atoms if a.kind in ("str_single", "str_rest"))
        self.other_atom: int = next(a.atom_id for a in atoms if a.kind == "other")
        self._resolved_defs: dict[str, frozenset[int]] = {}
        self._resolve_all_defs()

    def _resolve_all_defs(self) -> None:
        visiting: set[str] = set()

        def resolve(name: str) -> frozenset[int]:
            if name in self._resolved_defs:
                return self._resolved_defs[name]
            if name in visiting:
                raise CannotEvaluateError("cyclic_datatype_definition", name)
            visiting.add(name)
            res = self.eval_data_range(self._dt_defs[name], _visiting=visiting)
            visiting.remove(name)
            self._resolved_defs[name] = res
            return res

        for dt_name in self._dt_defs:
            resolve(dt_name)

    def atom_of(self, val: DataValue) -> int:
        if val.kind == "int":
            n = int(val.value)
            for a in self.atoms:
                if a.kind == "int_interval":
                    if (a.lo is None or n >= a.lo) and (a.hi is None or n <= a.hi):
                        return a.atom_id
        elif val.kind == "str":
            s = str(val.value)
            for a in self.atoms:
                if a.kind == "str_single" and a.str_val == s:
                    return a.atom_id
            for a in self.atoms:
                if a.kind == "str_rest":
                    return a.atom_id
        elif val.kind == "other":
            return self.other_atom
        raise CannotEvaluateError("unknown_data_value", repr(val))

    def eval_data_range(self, node: Any, _visiting: set[str] | None = None) -> frozenset[int]:
        if isinstance(node, str):
            if node == "rdfs:Literal":
                return self.all_atoms
            if node == "xsd:integer":
                return self.int_atoms
            if node == "xsd:string":
                return self.str_atoms
            if node in self._resolved_defs:
                return self._resolved_defs[node]
            if node in self._dt_defs:
                vis = _visiting if _visiting is not None else set()
                if node in vis:
                    raise CannotEvaluateError("cyclic_datatype_definition", node)
                vis.add(node)
                res = self.eval_data_range(self._dt_defs[node], _visiting=vis)
                vis.remove(node)
                self._resolved_defs[node] = res
                return res
            raise CannotEvaluateError("unsupported_datatype", node)

        if not isinstance(node, OFNNode):
            raise CannotEvaluateError("invalid_data_range", repr(node))

        h, a = node.head, node.args
        if h == "DataComplementOf" and len(a) == 1:
            return self.all_atoms - self.eval_data_range(a[0], _visiting)
        if h == "DataIntersectionOf" and len(a) >= 1:
            acc = self.eval_data_range(a[0], _visiting)
            for sub in a[1:]:
                acc = acc & self.eval_data_range(sub, _visiting)
            return acc
        if h == "DataUnionOf" and len(a) >= 1:
            acc = frozenset()
            for sub in a:
                acc = acc | self.eval_data_range(sub, _visiting)
            return acc
        if h == "DataOneOf" and len(a) >= 1:
            return frozenset(self.atom_of(parse_owl_literal(tok)) for tok in a)
        if h == "DatatypeRestriction" and len(a) >= 3 and len(a) % 2 == 1:
            base = a[0]
            if base != "xsd:integer":
                raise CannotEvaluateError("unsupported_facet_base_datatype", str(base))
            lo_bound: int | None = None
            hi_bound: int | None = None
            for i in range(1, len(a), 2):
                facet, val_tok = a[i], a[i + 1]
                dv = parse_owl_literal(val_tok)
                if dv.kind != "int":
                    raise CannotEvaluateError("invalid_integer_facet_value", val_tok)
                v = int(dv.value)
                if facet == "xsd:minInclusive":
                    lo_bound = v if lo_bound is None else max(lo_bound, v)
                elif facet == "xsd:minExclusive":
                    lo_bound = v + 1 if lo_bound is None else max(lo_bound, v + 1)
                elif facet == "xsd:maxInclusive":
                    hi_bound = v if hi_bound is None else min(hi_bound, v)
                elif facet == "xsd:maxExclusive":
                    hi_bound = v - 1 if hi_bound is None else min(hi_bound, v - 1)
                else:
                    raise CannotEvaluateError("unsupported_facet", str(facet))
            matched: set[int] = set()
            for atom in self.atoms:
                if atom.kind != "int_interval":
                    continue
                if lo_bound is not None and atom.hi is not None and atom.hi < lo_bound:
                    continue
                if hi_bound is not None and atom.lo is not None and atom.lo > hi_bound:
                    continue
                # Because all facet cut points are in int_points, every atom is
                # either wholly inside or wholly outside [lo_bound, hi_bound].
                if lo_bound is not None and atom.lo is None:
                    continue
                if hi_bound is not None and atom.hi is None:
                    continue
                matched.add(atom.atom_id)
            return frozenset(matched)
        raise CannotEvaluateError("unsupported_data_range", h)

    def cardinality(self, atom_set: frozenset[int]) -> int | None:
        total = 0
        for aid in atom_set:
            sz = self.atoms[aid].size
            if sz is None:
                return None
            total += sz
        return total

    def is_universal(self, atom_set: frozenset[int]) -> bool:
        return atom_set == self.all_atoms


def _collect_literal_points(node: Any, int_pts: set[int], str_vals: set[str]) -> None:
    if isinstance(node, str):
        if node.startswith('"') and "^^" in node:
            dv = parse_owl_literal(node)
            if dv.kind == "int":
                int_pts.add(int(dv.value))
            elif dv.kind == "str":
                str_vals.add(str(dv.value))
    elif isinstance(node, OFNNode):
        if node.head == "DatatypeRestriction" and len(node.args) >= 3:
            for i in range(1, len(node.args), 2):
                facet, val_tok = node.args[i], node.args[i + 1]
                dv = parse_owl_literal(val_tok)
                if dv.kind == "int":
                    v = int(dv.value)
                    int_pts.add(v)
                    if facet == "xsd:minExclusive":
                        int_pts.add(v + 1)
                    elif facet == "xsd:maxExclusive":
                        int_pts.add(v - 1)
        else:
            for a in node.args:
                _collect_literal_points(a, int_pts, str_vals)
    elif isinstance(node, list):
        for a in node:
            _collect_literal_points(a, int_pts, str_vals)


# ---------------------------------------------------------------------------
# TPTP TFF FiniteModel parser
# ---------------------------------------------------------------------------

_TFF_START_MARKER = "% SZS output start FiniteModel"
_TFF_END_MARKER = "% SZS output end FiniteModel"
_TFF_VAR = r"[A-Z][A-Za-z0-9_]*"
_TFF_CONST = r"(?:'[^']*'|[a-z0-9_$][A-Za-z0-9_$]*)"
_TFF_SORT = r"[a-z0-9_$][A-Za-z0-9_$]*"
_TFF_STMT_RE = re.compile(
    rf"tff\(\s*({_TFF_CONST})\s*,\s*(type|axiom)\s*,(.*?)\)\.",
    re.S,
)
_TYPE_SORT_RE = re.compile(rf"^({_TFF_CONST})\s*:\s*\$tType$")
_TYPE_CONST_RE = re.compile(rf"^({_TFF_CONST})\s*:\s*({_TFF_SORT})$")
_TYPE_PRED_RE = re.compile(
    rf"^({_TFF_CONST})\s*:\s*(?:({_TFF_SORT})|\(\s*({_TFF_SORT}(?:\s*\*\s*{_TFF_SORT})*)\s*\))\s*>\s*({_TFF_SORT})$"
)
_FINITE_DOM_RE = re.compile(
    rf"^!\s*\[\s*({_TFF_VAR})\s*:\s*({_TFF_SORT})\s*\]\s*:\s*\((.*)\)$",
    re.S,
)
_DOM_DISJ_L_RE = re.compile(rf"^({_TFF_VAR})\s*=\s*({_TFF_CONST})$")
_DOM_DISJ_R_RE = re.compile(rf"^({_TFF_CONST})\s*=\s*({_TFF_VAR})$")
_DISTINCT_CONJ_RE = re.compile(rf"^({_TFF_CONST})\s*!=\s*({_TFF_CONST})$")
_CONST_DEF_RE = re.compile(rf"^({_TFF_CONST})\s*=\s*({_TFF_CONST})$")
_PRED_LIT_RE = re.compile(
    rf"^(~?)\s*({_TFF_CONST})\(\s*({_TFF_CONST}(?:\s*,\s*{_TFF_CONST})*)\s*\)$"
)


def _norm_atom(tok: str) -> str:
    return tok[1:-1] if len(tok) >= 2 and tok[0] == "'" and tok[-1] == "'" else tok


@dataclasses.dataclass
class PrintedModel:
    domains: dict[str, tuple[str, ...]]
    constants: dict[str, str]
    predicates: dict[str, dict[tuple[str, ...], bool]]
    pred_sorts: dict[str, tuple[str, ...]]
    const_sorts: dict[str, str]


def parse_tff_model(text: str) -> PrintedModel:
    start_idx = text.find(_TFF_START_MARKER)
    if start_idx < 0:
        raise CannotEvaluateError("missing_finite_model", "no SZS start FiniteModel marker")
    line_end = text.find("\n", start_idx)
    if line_end < 0:
        raise CannotEvaluateError("missing_finite_model", "truncated SZS start marker")
    end_idx = text.find(_TFF_END_MARKER, line_end)
    if end_idx < 0:
        raise CannotEvaluateError("truncated_finite_model", "no SZS end FiniteModel marker")
    if text.find(_TFF_START_MARKER, end_idx + len(_TFF_END_MARKER)) >= 0:
        raise CannotEvaluateError("multiple_finite_models", "more than one SZS FiniteModel block")

    block = text[line_end + 1 : end_idx]

    declared_sorts: set[str] = {"$i"}
    domains: dict[str, tuple[str, ...]] = {}
    distinct_pairs: dict[str, set[tuple[str, str]]] = {}
    constants: dict[str, str] = {}
    predicates: dict[str, dict[tuple[str, ...], bool]] = {}
    pred_sorts: dict[str, tuple[str, ...]] = {}
    const_sorts: dict[str, str] = {}

    last_end = 0
    for m in _TFF_STMT_RE.finditer(block):
        gap = block[last_end : m.start()].strip()
        if gap:
            raise CannotEvaluateError("unexpected_tff_content", gap[:80])
        last_end = m.end()
        name = _norm_atom(m.group(1))
        role = m.group(2)
        body = m.group(3).strip()

        if role == "type":
            sm = _TYPE_SORT_RE.fullmatch(body)
            if sm:
                declared_sorts.add(_norm_atom(sm.group(1)))
                continue
            pm = _TYPE_PRED_RE.fullmatch(body)
            if pm:
                sym = _norm_atom(pm.group(1))
                ret_sort = pm.group(4)
                if ret_sort != "$o":
                    raise CannotEvaluateError("unsupported_function_symbol", f"{sym}:{body}")
                arg_str = pm.group(2) if pm.group(2) is not None else pm.group(3)
                arg_sorts = tuple(s.strip() for s in arg_str.split("*"))
                if sym in pred_sorts:
                    raise CannotEvaluateError("duplicate_type_declaration", sym)
                pred_sorts[sym] = arg_sorts
                continue
            cm = _TYPE_CONST_RE.fullmatch(body)
            if cm:
                sym = _norm_atom(cm.group(1))
                ty = cm.group(2)
                if sym in const_sorts:
                    raise CannotEvaluateError("duplicate_type_declaration", sym)
                const_sorts[sym] = ty
                continue
            raise CannotEvaluateError("malformed_tff_type", body[:80])
        elif role == "axiom":
            if name.startswith("finite_domain_"):
                srt = name[len("finite_domain_") :]
                if srt in domains:
                    raise CannotEvaluateError("duplicate_finite_domain", srt)
                fm = _FINITE_DOM_RE.fullmatch(body)
                if not fm:
                    raise CannotEvaluateError("malformed_finite_domain", f"{srt}: {body[:80]}")
                var_name, q_sort, inner = fm.group(1), fm.group(2), fm.group(3).strip()
                if q_sort != srt:
                    raise CannotEvaluateError("finite_domain_sort_mismatch", f"{srt} vs {q_sort}")
                if not inner:
                    raise CannotEvaluateError("empty_domain", srt)
                elems: list[str] = []
                seen_elems: set[str] = set()
                for part in inner.split("|"):
                    p = part.strip()
                    dl = _DOM_DISJ_L_RE.fullmatch(p)
                    dr = _DOM_DISJ_R_RE.fullmatch(p) if not dl else None
                    if dl and dl.group(1) == var_name:
                        elem = _norm_atom(dl.group(2))
                    elif dr and dr.group(2) == var_name:
                        elem = _norm_atom(dr.group(1))
                    else:
                        raise CannotEvaluateError("malformed_finite_domain", f"{srt}: {p[:80]}")
                    if elem in seen_elems:
                        raise CannotEvaluateError("duplicate_domain_element", f"{srt}: {elem}")
                    seen_elems.add(elem)
                    elems.append(elem)
                domains[srt] = tuple(elems)
            elif name.startswith("distinct_domain_"):
                srt = name[len("distinct_domain_") :]
                if srt in distinct_pairs:
                    raise CannotEvaluateError("duplicate_distinct_domain", srt)
                if not body:
                    raise CannotEvaluateError("malformed_distinct_domain", f"{srt}: empty body")
                pairs: set[tuple[str, str]] = set()
                for part in body.split("&"):
                    p = part.strip()
                    nm = _DISTINCT_CONJ_RE.fullmatch(p)
                    if not nm:
                        raise CannotEvaluateError("malformed_distinct_domain", f"{srt}: {p[:80]}")
                    a, b = _norm_atom(nm.group(1)), _norm_atom(nm.group(2))
                    if a == b:
                        raise CannotEvaluateError("malformed_distinct_domain", f"{srt}: self inequality {a}")
                    pairs.add((a, b) if a < b else (b, a))
                distinct_pairs[srt] = pairs
            elif name.endswith("_definition"):
                expected_sym = name[: -len("_definition")]
                if expected_sym in constants:
                    raise CannotEvaluateError("duplicate_constant_definition", expected_sym)
                cm = _CONST_DEF_RE.fullmatch(body)
                if not cm:
                    raise CannotEvaluateError("malformed_definition", f"{name}: {body[:80]}")
                lhs, rhs = _norm_atom(cm.group(1)), _norm_atom(cm.group(2))
                if lhs != expected_sym:
                    raise CannotEvaluateError("definition_name_mismatch", f"{expected_sym} vs {lhs}")
                constants[lhs] = rhs
            elif name.startswith("predicate_"):
                psym = name[len("predicate_") :]
                if psym in predicates:
                    raise CannotEvaluateError("duplicate_predicate_axiom", psym)
                if not body:
                    raise CannotEvaluateError("malformed_predicate_literal", f"{psym}: empty body")
                table: dict[tuple[str, ...], bool] = {}
                for part in body.split("&"):
                    p = part.strip()
                    if not p:
                        raise CannotEvaluateError("malformed_predicate_literal", f"{psym}: empty conjunct")
                    lm = _PRED_LIT_RE.fullmatch(p)
                    if not lm:
                        raise CannotEvaluateError("malformed_predicate_literal", f"{psym}: {p[:80]}")
                    neg, lit_sym, args_str = lm.groups()
                    if _norm_atom(lit_sym) != psym:
                        raise CannotEvaluateError("predicate_name_mismatch", f"{psym} vs {lit_sym}")
                    key = tuple(_norm_atom(a.strip()) for a in args_str.split(","))
                    val = neg == ""
                    if key in table:
                        if table[key] != val:
                            raise RefutedError("contradictory_model_predicate", f"{psym}{key}")
                        raise CannotEvaluateError("duplicate_predicate_tuple", f"{psym}{key}")
                    table[key] = val
                predicates[psym] = table
            else:
                raise CannotEvaluateError("unexpected_tff_axiom", name)

    tail = block[last_end:].strip()
    if tail:
        raise CannotEvaluateError("unexpected_tff_content", tail[:80])

    # Verify declared sorts and domain elements
    domain_sets: dict[str, frozenset[str]] = {}
    for srt, elems in domains.items():
        if srt not in declared_sorts:
            raise CannotEvaluateError("undeclared_domain_sort", srt)
        for elem in elems:
            if const_sorts.get(elem) != srt:
                raise CannotEvaluateError("undeclared_domain_element", f"{srt}:{elem}")
        domain_sets[srt] = frozenset(elems)

    # Verify distinct_domain_<sort> covers all and only pairs of declared domain elements
    for srt, pairs in distinct_pairs.items():
        if srt not in domain_sets:
            raise CannotEvaluateError("distinct_domain_without_finite_domain", srt)
        dset = domain_sets[srt]
        for a, b in pairs:
            if a not in dset or b not in dset:
                raise CannotEvaluateError("distinct_domain_unknown_element", f"{srt}:{a},{b}")
    for srt, elems in domains.items():
        if len(elems) > 1:
            expected = len(elems) * (len(elems) - 1) // 2
            if len(distinct_pairs.get(srt, set())) != expected:
                raise CannotEvaluateError("incomplete_distinct_domain", srt)

    # Verify every constant definition refers to a declared constant and an element of its sort
    for sym, elem in constants.items():
        srt = const_sorts.get(sym)
        if srt is None or srt not in domain_sets:
            raise CannotEvaluateError("undeclared_constant", sym)
        if elem not in domain_sets[srt]:
            raise CannotEvaluateError("constant_outside_sort_domain", f"{sym}={elem}")

    # Verify completeness and argument domains of every printed predicate table
    for psym, table in predicates.items():
        sorts = pred_sorts.get(psym)
        if sorts is None:
            raise CannotEvaluateError("undeclared_predicate", psym)
        expected_size = 1
        sort_doms: list[frozenset[str]] = []
        for s in sorts:
            if s not in domain_sets:
                raise CannotEvaluateError("missing_predicate_sort_domain", f"{psym}:{s}")
            sort_doms.append(domain_sets[s])
            expected_size *= len(domains[s])
        arity = len(sorts)
        for key in table:
            if len(key) != arity:
                raise CannotEvaluateError("predicate_arity_mismatch", f"{psym}{key}")
            for arg, dset in zip(key, sort_doms):
                if arg not in dset:
                    raise CannotEvaluateError("predicate_arg_outside_domain", f"{psym}{key}")
        if len(table) != expected_size:
            raise CannotEvaluateError(
                "incomplete_predicate_table",
                f"{psym}: {len(table)} != {expected_size}",
            )

    return PrintedModel(
        domains=domains,
        constants=constants,
        predicates=predicates,
        pred_sorts=pred_sorts,
        const_sorts=const_sorts,
    )


# ---------------------------------------------------------------------------
# Concrete OWL 2 Direct Semantics interpretation & data realization
# ---------------------------------------------------------------------------


@dataclasses.dataclass
class OWLInterpretation:
    obj_domain: tuple[str, ...]
    classes: dict[str, frozenset[str]]
    obj_props: dict[str, dict[str, frozenset[str]]]
    individuals: dict[str, str]
    data_prop_d: dict[str, frozenset[DataValue]]
    data_realization: dict[str, DataValue]
    dt_system: DatatypeSystem
    named_individuals: frozenset[str]
    omitted_symbols: tuple[str, ...]


def _build_adj(dom: tuple[str, ...], table: dict[tuple[str, ...], bool] | None) -> dict[str, frozenset[str]]:
    if table is None:
        empty: frozenset[str] = frozenset()
        return {x: empty for x in dom}
    out: dict[str, set[str]] = {x: set() for x in dom}
    for (x, y), truth in table.items():
        if truth:
            out[x].add(y)
    return {x: frozenset(ys) for x, ys in out.items()}


def realize_interpretation(
    model: PrintedModel,
    premise: ParsedOntology,
    non_conclusion: ParsedOntology | None = None,
) -> OWLInterpretation:
    """Turn a printed TFF finite model into a real OWL 2 Direct Semantics model."""
    # 1. Determine object domain sort (obj if two-sorted, else $i)
    if "obj" in model.domains:
        obj_sort = "obj"
    elif "$i" in model.domains:
        obj_sort = "$i"
    else:
        raise CannotEvaluateError("missing_object_domain")
    obj_dom = model.domains[obj_sort]
    if not obj_dom:
        raise RefutedError("empty_object_domain")
    obj_set = frozenset(obj_dom)

    # 2. Build exact infinite datatype partition from ontology literals & facets
    int_pts: set[int] = set()
    str_vals: set[str] = set()
    for ax in premise.axioms:
        _collect_literal_points(ax, int_pts, str_vals)
    if non_conclusion is not None:
        for ax in non_conclusion.axioms:
            _collect_literal_points(ax, int_pts, str_vals)
    dt_system = DatatypeSystem(int_pts, str_vals, premise.datatype_defs)

    # 3. Extract object-level extensions via naming convention (verifying printed sorts)
    omitted: list[str] = []
    classes: dict[str, frozenset[str]] = {}
    for owl_c, sym in ((":A", "c_A"), (":B", "c_B")):
        if sym in model.predicates:
            if model.pred_sorts.get(sym) != (obj_sort,):
                raise CannotEvaluateError("predicate_sort_mismatch", f"{sym}:{model.pred_sorts.get(sym)}")
            classes[owl_c] = frozenset(k[0] for k, v in model.predicates[sym].items() if v)
        else:
            classes[owl_c] = frozenset()
            omitted.append(sym)

    obj_props: dict[str, dict[str, frozenset[str]]] = {}
    for owl_p, sym in ((":r", "p_r"), (":s", "p_s")):
        if sym in model.predicates:
            if model.pred_sorts.get(sym) != (obj_sort, obj_sort):
                raise CannotEvaluateError("predicate_sort_mismatch", f"{sym}:{model.pred_sorts.get(sym)}")
            obj_props[owl_p] = _build_adj(obj_dom, model.predicates[sym])
        else:
            obj_props[owl_p] = _build_adj(obj_dom, None)
            omitted.append(sym)

    individuals: dict[str, str] = {}
    for owl_i, sym in ((":a", "i_a"), (":b", "i_b")):
        if sym in model.constants:
            if model.const_sorts.get(sym) != obj_sort:
                raise CannotEvaluateError("constant_sort_mismatch", f"{sym}:{model.const_sorts.get(sym)}")
            val = model.constants[sym]
            if val not in obj_set:
                raise RefutedError("individual_outside_domain", f"{sym}={val}")
            individuals[owl_i] = val
        else:
            individuals[owl_i] = obj_dom[0]
            omitted.append(sym)

    # 4. Realize abstract data sort U -> Delta_D injectively
    phi: dict[str, DataValue] = {}
    dp_d_map: dict[str, frozenset[DataValue]] = {x: frozenset() for x in obj_dom}

    if "dat" in model.domains:
        dat_dom = model.domains["dat"]
        dat_set = frozenset(dat_dom)
        needed_dt_preds = ("dt_integer", "dt_string", "dt_int_le0", "dt_int_ge1")
        missing_dt = [p for p in needed_dt_preds if p not in model.predicates]
        if missing_dt:
            raise CannotEvaluateError("missing_datatype_predicates", ",".join(missing_dt))
        for dp_name in needed_dt_preds:
            if model.pred_sorts.get(dp_name) != ("dat",):
                raise CannotEvaluateError("predicate_sort_mismatch", f"{dp_name}:{model.pred_sorts.get(dp_name)}")
        if "dp_d" in model.predicates and model.pred_sorts.get("dp_d") != (obj_sort, "dat"):
            raise CannotEvaluateError("predicate_sort_mismatch", f"dp_d:{model.pred_sorts.get('dp_d')}")
        if "dt_def_dt" in model.predicates and model.pred_sorts.get("dt_def_dt") != ("dat",):
            raise CannotEvaluateError("predicate_sort_mismatch", f"dt_def_dt:{model.pred_sorts.get('dt_def_dt')}")
        for lsym in ("lit_int_0", "lit_int_1"):
            if lsym in model.constants and model.const_sorts.get(lsym) != "dat":
                raise CannotEvaluateError("constant_sort_mismatch", f"{lsym}:{model.const_sorts.get(lsym)}")

        u0 = model.constants.get("lit_int_0")
        u1 = model.constants.get("lit_int_1")
        if u0 is not None and u0 not in dat_set:
            raise RefutedError("literal_outside_dat_domain", f"lit_int_0={u0}")
        if u1 is not None and u1 not in dat_set:
            raise RefutedError("literal_outside_dat_domain", f"lit_int_1={u1}")
        if u0 is not None and u1 is not None and u0 == u1:
            raise RefutedError("datatype_map_violation", "lit_int_0 == lit_int_1 (0 != 1 in xsd:integer)")

        p_int = model.predicates["dt_integer"]
        p_str = model.predicates["dt_string"]
        p_le0 = model.predicates["dt_int_le0"]
        p_ge1 = model.predicates["dt_int_ge1"]

        next_neg = -1
        next_pos = 2
        next_str = 1
        next_oth = 1

        for u in dat_dom:
            is_int = p_int[(u,)]
            is_str = p_str[(u,)]
            is_le0 = p_le0[(u,)]
            is_ge1 = p_ge1[(u,)]

            # Verify OWL 2 datatype map partition invariants on every abstract data element
            if is_int and is_str:
                raise RefutedError("datatype_map_violation", f"{u} in both xsd:integer and xsd:string")
            if is_le0 and is_ge1:
                raise RefutedError("datatype_map_violation", f"{u} in both <=0 and >=1")
            if is_int != (is_le0 or is_ge1):
                raise RefutedError("datatype_map_violation", f"{u} violates xsd:integer = (<=0) U (>=1)")

            if u == u0:
                if not is_le0:
                    raise RefutedError("datatype_map_violation", f"lit_int_0 ({u}) not in xsd:integer <= 0")
                phi[u] = DataValue("int", 0)
            elif u == u1:
                if not is_ge1:
                    raise RefutedError("datatype_map_violation", f"lit_int_1 ({u}) not in xsd:integer >= 1")
                phi[u] = DataValue("int", 1)
            elif is_le0:
                phi[u] = DataValue("int", next_neg)
                next_neg -= 1
            elif is_ge1:
                phi[u] = DataValue("int", next_pos)
                next_pos += 1
            elif is_str:
                phi[u] = DataValue("str", f"s{next_str}")
                next_str += 1
            else:
                phi[u] = DataValue("other", next_oth)
                next_oth += 1

        # Build concrete finite relation (:d)^DP subset Delta_I x Delta_D
        if "dp_d" in model.predicates:
            d_acc: dict[str, set[DataValue]] = {x: set() for x in obj_dom}
            for (x, u), truth in model.predicates["dp_d"].items():
                if truth:
                    d_acc[x].add(phi[u])
            dp_d_map = {x: frozenset(vs) for x, vs in d_acc.items()}
        else:
            omitted.append("dp_d")

        # Verify printed dt_def_dt (if present) against OWL DatatypeDefinition(:dt DR)
        if "dt_def_dt" in model.predicates and ":dt" in premise.datatype_defs:
            dt_atoms = dt_system.eval_data_range(":dt")
            p_dt = model.predicates["dt_def_dt"]
            for u in dat_dom:
                expected = dt_system.atom_of(phi[u]) in dt_atoms
                if p_dt[(u,)] != expected:
                    raise RefutedError(
                        "datatype_definition_violation",
                        f"dt_def_dt({u})={p_dt[(u,)]} disagrees with phi({u})={phi[u].format_owl()}",
                    )
    else:
        if "dp_d" in model.predicates:
            raise CannotEvaluateError("dp_d_without_dat_sort")

    all_named = premise.named_individuals
    if non_conclusion is not None:
        all_named = all_named | non_conclusion.named_individuals
    for ind in all_named:
        if ind not in individuals:
            raise CannotEvaluateError("unsupported_individual", ind)

    return OWLInterpretation(
        obj_domain=obj_dom,
        classes=classes,
        obj_props=obj_props,
        individuals=individuals,
        data_prop_d=dp_d_map,
        data_realization=phi,
        dt_system=dt_system,
        named_individuals=all_named,
        omitted_symbols=tuple(omitted),
    )


# ---------------------------------------------------------------------------
# Direct Semantics evaluation of OWL 2 expressions and axioms
# ---------------------------------------------------------------------------


class DirectSemanticsEvaluator:
    """Evaluates OWL 2 DL expressions and axioms directly on an OWLInterpretation."""

    def __init__(self, interp: OWLInterpretation) -> None:
        self.interp = interp
        self.dom = interp.obj_domain
        self.dom_set = frozenset(interp.obj_domain)
        self._top_op: dict[str, frozenset[str]] = {x: self.dom_set for x in self.dom}
        self._bot_op: dict[str, frozenset[str]] = {x: frozenset() for x in self.dom}
        self._d_nonempty = any(bool(vs) for vs in interp.data_prop_d.values())

    # -- Object property expressions (Section 2.2.1) --

    def eval_ope(self, node: Any) -> dict[str, frozenset[str]]:
        if isinstance(node, str):
            if node == "owl:topObjectProperty":
                return self._top_op
            if node == "owl:bottomObjectProperty":
                return self._bot_op
            if node in self.interp.obj_props:
                return self.interp.obj_props[node]
            raise CannotEvaluateError("unsupported_object_property", node)
        if isinstance(node, OFNNode) and node.head == "ObjectInverseOf" and len(node.args) == 1:
            base = self.eval_ope(node.args[0])
            inv: dict[str, set[str]] = {x: set() for x in self.dom}
            for x, ys in base.items():
                for y in ys:
                    inv[y].add(x)
            return {x: frozenset(ys) for x, ys in inv.items()}
        raise CannotEvaluateError("unsupported_object_property_expr", format_ofn_node(node))

    def _compose_chain(self, opes: list[Any]) -> dict[str, frozenset[str]]:
        if not opes:
            raise CannotEvaluateError("empty_object_property_chain")
        rel = self.eval_ope(opes[0])
        for nxt in opes[1:]:
            nxt_rel = self.eval_ope(nxt)
            comp: dict[str, frozenset[str]] = {}
            for x in self.dom:
                reached: set[str] = set()
                for mid in rel[x]:
                    reached.update(nxt_rel[mid])
                comp[x] = frozenset(reached)
            rel = comp
        return rel

    # -- Data property expressions (Section 2.2.1) --

    def _check_dpe_name(self, node: Any) -> str:
        if isinstance(node, str) and node in (":d", "owl:topDataProperty", "owl:bottomDataProperty"):
            return node
        raise CannotEvaluateError("unsupported_data_property", format_ofn_node(node))

    # -- Class expressions (Section 2.2.3, Table 3) --

    def eval_ce(self, node: Any) -> frozenset[str]:
        if isinstance(node, str):
            if node == "owl:Thing":
                return self.dom_set
            if node == "owl:Nothing":
                return frozenset()
            if node in self.interp.classes:
                return self.interp.classes[node]
            raise CannotEvaluateError("unsupported_class", node)

        if not isinstance(node, OFNNode):
            raise CannotEvaluateError("invalid_class_expr", repr(node))

        h, a = node.head, node.args
        if h == "ObjectIntersectionOf" and len(a) >= 1:
            acc = self.eval_ce(a[0])
            for sub in a[1:]:
                acc = acc & self.eval_ce(sub)
            return acc
        if h == "ObjectUnionOf" and len(a) >= 1:
            acc: frozenset[str] = frozenset()
            for sub in a:
                acc = acc | self.eval_ce(sub)
            return acc
        if h == "ObjectComplementOf" and len(a) == 1:
            return self.dom_set - self.eval_ce(a[0])
        if h == "ObjectOneOf" and len(a) >= 1:
            return frozenset(self._ind(tok) for tok in a)
        if h == "ObjectSomeValuesFrom" and len(a) == 2:
            rel = self.eval_ope(a[0])
            ce = self.eval_ce(a[1])
            return frozenset(x for x in self.dom if not rel[x].isdisjoint(ce))
        if h == "ObjectAllValuesFrom" and len(a) == 2:
            rel = self.eval_ope(a[0])
            ce = self.eval_ce(a[1])
            return frozenset(x for x in self.dom if rel[x] <= ce)
        if h == "ObjectHasValue" and len(a) == 2:
            rel = self.eval_ope(a[0])
            target = self._ind(a[1])
            return frozenset(x for x in self.dom if target in rel[x])
        if h == "ObjectHasSelf" and len(a) == 1:
            rel = self.eval_ope(a[0])
            return frozenset(x for x in self.dom if x in rel[x])
        if h in ("ObjectMinCardinality", "ObjectMaxCardinality", "ObjectExactCardinality") and len(a) in (2, 3):
            n = self._nonneg_int(a[0])
            rel = self.eval_ope(a[1])
            ce = self.eval_ce(a[2]) if len(a) == 3 else self.dom_set
            if h == "ObjectMinCardinality":
                return frozenset(x for x in self.dom if len(rel[x] & ce) >= n)
            if h == "ObjectMaxCardinality":
                return frozenset(x for x in self.dom if len(rel[x] & ce) <= n)
            return frozenset(x for x in self.dom if len(rel[x] & ce) == n)

        # Data property class expressions evaluated over infinite Delta_D
        if h == "DataSomeValuesFrom" and len(a) == 2:
            dpe = self._check_dpe_name(a[0])
            dr_atoms = self.interp.dt_system.eval_data_range(a[1])
            if dpe == "owl:bottomDataProperty":
                return frozenset()
            if dpe == "owl:topDataProperty":
                return self.dom_set if dr_atoms else frozenset()
            atom_of = self.interp.dt_system.atom_of
            return frozenset(
                x for x in self.dom if any(atom_of(v) in dr_atoms for v in self.interp.data_prop_d[x])
            )
        if h == "DataAllValuesFrom" and len(a) == 2:
            dpe = self._check_dpe_name(a[0])
            dr_atoms = self.interp.dt_system.eval_data_range(a[1])
            if dpe == "owl:bottomDataProperty":
                return self.dom_set
            if dpe == "owl:topDataProperty":
                return self.dom_set if self.interp.dt_system.is_universal(dr_atoms) else frozenset()
            atom_of = self.interp.dt_system.atom_of
            return frozenset(
                x for x in self.dom if all(atom_of(v) in dr_atoms for v in self.interp.data_prop_d[x])
            )
        if h == "DataHasValue" and len(a) == 2:
            dpe = self._check_dpe_name(a[0])
            val = parse_owl_literal(a[1])
            if dpe == "owl:bottomDataProperty":
                return frozenset()
            if dpe == "owl:topDataProperty":
                return self.dom_set
            return frozenset(x for x in self.dom if val in self.interp.data_prop_d[x])
        if h in ("DataMinCardinality", "DataMaxCardinality", "DataExactCardinality") and len(a) in (2, 3):
            n = self._nonneg_int(a[0])
            dpe = self._check_dpe_name(a[1])
            dr_atoms = (
                self.interp.dt_system.eval_data_range(a[2])
                if len(a) == 3
                else self.interp.dt_system.all_atoms
            )
            if dpe == "owl:bottomDataProperty":
                ok = (0 >= n) if h == "DataMinCardinality" else ((0 <= n) if h == "DataMaxCardinality" else (0 == n))
                return self.dom_set if ok else frozenset()
            if dpe == "owl:topDataProperty":
                card = self.interp.dt_system.cardinality(dr_atoms)  # None = infinity
                if h == "DataMinCardinality":
                    ok = card is None or card >= n
                elif h == "DataMaxCardinality":
                    ok = card is not None and card <= n
                else:
                    ok = card is not None and card == n
                return self.dom_set if ok else frozenset()
            atom_of = self.interp.dt_system.atom_of
            out: set[str] = set()
            for x in self.dom:
                cnt = sum(1 for v in self.interp.data_prop_d[x] if atom_of(v) in dr_atoms)
                if (
                    (h == "DataMinCardinality" and cnt >= n)
                    or (h == "DataMaxCardinality" and cnt <= n)
                    or (h == "DataExactCardinality" and cnt == n)
                ):
                    out.add(x)
            return frozenset(out)

        raise CannotEvaluateError("unsupported_class_expr", h)

    def _ind(self, tok: Any) -> str:
        if isinstance(tok, str) and tok in self.interp.individuals:
            return self.interp.individuals[tok]
        raise CannotEvaluateError("unsupported_individual", repr(tok))

    def _nonneg_int(self, tok: Any) -> int:
        if isinstance(tok, str) and tok.isdigit():
            return int(tok)
        raise CannotEvaluateError("invalid_cardinality", repr(tok))

    # -- Data property inclusion/disjointness over infinite Delta_D --

    def _sub_dpe(self, p1: str, p2: str) -> bool:
        if p1 == p2 or p1 == "owl:bottomDataProperty" or p2 == "owl:topDataProperty":
            return True
        if p1 == "owl:topDataProperty":
            # Delta_I x Delta_D is infinite; neither :d (finite) nor bottom (empty) contains it.
            return False
        # p1 == ":d" and p2 == "owl:bottomDataProperty"
        return not self._d_nonempty

    def _disj_dpe(self, p1: str, p2: str) -> bool:
        if p1 == "owl:bottomDataProperty" or p2 == "owl:bottomDataProperty":
            return True
        if p1 == "owl:topDataProperty" and p2 == "owl:topDataProperty":
            return False
        # At least one is ":d" and the other is ":d" or "owl:topDataProperty"
        return not self._d_nonempty

    # -- Axioms (Section 2.3, Tables 5–10) --

    def check_axiom(self, ax: OFNNode) -> bool:
        h = ax.head
        a = _strip_leading_annotations(ax.args)

        # Class expression axioms (Table 5)
        if h == "SubClassOf" and len(a) == 2:
            return self.eval_ce(a[0]) <= self.eval_ce(a[1])
        if h == "EquivalentClasses" and len(a) >= 2:
            first = self.eval_ce(a[0])
            return all(self.eval_ce(sub) == first for sub in a[1:])
        if h == "DisjointClasses" and len(a) >= 2:
            sets = [self.eval_ce(sub) for sub in a]
            for i in range(len(sets)):
                for j in range(i + 1, len(sets)):
                    if not sets[i].isdisjoint(sets[j]):
                        return False
            return True
        if h == "DisjointUnion" and len(a) >= 3:
            target = self.eval_ce(a[0])
            parts = [self.eval_ce(sub) for sub in a[1:]]
            union: frozenset[str] = frozenset()
            for i, p in enumerate(parts):
                for j in range(i + 1, len(parts)):
                    if not p.isdisjoint(parts[j]):
                        return False
                union = union | p
            return target == union

        # Object property axioms (Table 6)
        if h == "SubObjectPropertyOf" and len(a) == 2:
            if isinstance(a[0], OFNNode) and a[0].head == "ObjectPropertyChain":
                r1 = self._compose_chain(list(a[0].args))
            else:
                r1 = self.eval_ope(a[0])
            r2 = self.eval_ope(a[1])
            return all(r1[x] <= r2[x] for x in self.dom)
        if h == "EquivalentObjectProperties" and len(a) >= 2:
            first = self.eval_ope(a[0])
            return all(self.eval_ope(sub) == first for sub in a[1:])
        if h == "DisjointObjectProperties" and len(a) >= 2:
            rels = [self.eval_ope(sub) for sub in a]
            for i in range(len(rels)):
                for j in range(i + 1, len(rels)):
                    if any(not rels[i][x].isdisjoint(rels[j][x]) for x in self.dom):
                        return False
            return True
        if h == "InverseObjectProperties" and len(a) == 2:
            r1 = self.eval_ope(a[0])
            r2 = self.eval_ope(a[1])
            return all((y in r1[x]) == (x in r2[y]) for x in self.dom for y in self.dom)
        if h == "ObjectPropertyDomain" and len(a) == 2:
            rel = self.eval_ope(a[0])
            ce = self.eval_ce(a[1])
            return all((not rel[x]) or (x in ce) for x in self.dom)
        if h == "ObjectPropertyRange" and len(a) == 2:
            rel = self.eval_ope(a[0])
            ce = self.eval_ce(a[1])
            return all(rel[x] <= ce for x in self.dom)
        if h == "FunctionalObjectProperty" and len(a) == 1:
            rel = self.eval_ope(a[0])
            return all(len(rel[x]) <= 1 for x in self.dom)
        if h == "InverseFunctionalObjectProperty" and len(a) == 1:
            rel = self.eval_ope(a[0])
            in_deg: dict[str, int] = {x: 0 for x in self.dom}
            for x in self.dom:
                for y in rel[x]:
                    in_deg[y] += 1
                    if in_deg[y] > 1:
                        return False
            return True
        if h == "ReflexiveObjectProperty" and len(a) == 1:
            rel = self.eval_ope(a[0])
            return all(x in rel[x] for x in self.dom)
        if h == "IrreflexiveObjectProperty" and len(a) == 1:
            rel = self.eval_ope(a[0])
            return all(x not in rel[x] for x in self.dom)
        if h == "SymmetricObjectProperty" and len(a) == 1:
            rel = self.eval_ope(a[0])
            return all(x in rel[y] for x in self.dom for y in rel[x])
        if h == "AsymmetricObjectProperty" and len(a) == 1:
            rel = self.eval_ope(a[0])
            return all(x not in rel[y] for x in self.dom for y in rel[x])
        if h == "TransitiveObjectProperty" and len(a) == 1:
            rel = self.eval_ope(a[0])
            return all(rel[y] <= rel[x] for x in self.dom for y in rel[x])

        # Data property axioms (Table 7)
        if h == "SubDataPropertyOf" and len(a) == 2:
            return self._sub_dpe(self._check_dpe_name(a[0]), self._check_dpe_name(a[1]))
        if h == "EquivalentDataProperties" and len(a) >= 2:
            ps = [self._check_dpe_name(sub) for sub in a]
            return all(self._sub_dpe(ps[0], p) and self._sub_dpe(p, ps[0]) for p in ps[1:])
        if h == "DisjointDataProperties" and len(a) >= 2:
            ps = [self._check_dpe_name(sub) for sub in a]
            for i in range(len(ps)):
                for j in range(i + 1, len(ps)):
                    if not self._disj_dpe(ps[i], ps[j]):
                        return False
            return True
        if h == "DataPropertyDomain" and len(a) == 2:
            dpe = self._check_dpe_name(a[0])
            ce = self.eval_ce(a[1])
            if dpe == "owl:bottomDataProperty":
                return True
            if dpe == "owl:topDataProperty":
                return ce == self.dom_set
            return all((not self.interp.data_prop_d[x]) or (x in ce) for x in self.dom)
        if h == "DataPropertyRange" and len(a) == 2:
            dpe = self._check_dpe_name(a[0])
            dr_atoms = self.interp.dt_system.eval_data_range(a[1])
            if dpe == "owl:bottomDataProperty":
                return True
            if dpe == "owl:topDataProperty":
                return self.interp.dt_system.is_universal(dr_atoms)
            atom_of = self.interp.dt_system.atom_of
            return all(atom_of(v) in dr_atoms for x in self.dom for v in self.interp.data_prop_d[x])
        if h == "FunctionalDataProperty" and len(a) == 1:
            dpe = self._check_dpe_name(a[0])
            if dpe == "owl:bottomDataProperty":
                return True
            if dpe == "owl:topDataProperty":
                return False  # |Delta_D| = inf > 1 and Delta_I != empty
            return all(len(self.interp.data_prop_d[x]) <= 1 for x in self.dom)

        # Datatype definitions (Table 8): satisfied iff (DT)^DT = (DR)^DT
        if h == "DatatypeDefinition" and len(a) == 2:
            return self.interp.dt_system.eval_data_range(a[0]) == self.interp.dt_system.eval_data_range(a[1])

        # Keys (Table 9, 2nd Ed.) — binds named individuals ONLY (x, y, and every object-key target z_i in NAMED)
        if h == "HasKey" and len(a) == 3 and isinstance(a[1], list) and isinstance(a[2], list):
            ce = self.eval_ce(a[0])
            opes = [self.eval_ope(ope) for ope in a[1]]
            dpes = [self._check_dpe_name(dpe) for dpe in a[2]]
            named_set = frozenset(self.interp.individuals[ind] for ind in self.interp.named_individuals)
            candidates = sorted(ce & named_set)
            for i in range(len(candidates)):
                x = candidates[i]
                for j in range(i + 1, len(candidates)):
                    y = candidates[j]
                    # x != y since candidates has distinct elements of Delta_I
                    op_match = all(bool(r[x] & r[y] & named_set) for r in opes)
                    if not op_match:
                        continue
                    dp_match = True
                    for dpe in dpes:
                        if dpe == "owl:bottomDataProperty":
                            dp_match = False
                            break
                        if dpe == "owl:topDataProperty":
                            continue  # Delta_D is non-empty
                        if self.interp.data_prop_d[x].isdisjoint(self.interp.data_prop_d[y]):
                            dp_match = False
                            break
                    if dp_match:
                        return False
            return True

        # Assertions (Table 10)
        if h == "SameIndividual" and len(a) >= 2:
            first = self._ind(a[0])
            return all(self._ind(sub) == first for sub in a[1:])
        if h == "DifferentIndividuals" and len(a) >= 2:
            inds = [self._ind(sub) for sub in a]
            return len(set(inds)) == len(inds)
        if h == "ClassAssertion" and len(a) == 2:
            return self._ind(a[1]) in self.eval_ce(a[0])
        if h == "ObjectPropertyAssertion" and len(a) == 3:
            return self._ind(a[2]) in self.eval_ope(a[0])[self._ind(a[1])]
        if h == "NegativeObjectPropertyAssertion" and len(a) == 3:
            return self._ind(a[2]) not in self.eval_ope(a[0])[self._ind(a[1])]
        if h == "DataPropertyAssertion" and len(a) == 3:
            dpe = self._check_dpe_name(a[0])
            x = self._ind(a[1])
            v = parse_owl_literal(a[2])
            if dpe == "owl:bottomDataProperty":
                return False
            if dpe == "owl:topDataProperty":
                return True
            return v in self.interp.data_prop_d[x]
        if h == "NegativeDataPropertyAssertion" and len(a) == 3:
            dpe = self._check_dpe_name(a[0])
            x = self._ind(a[1])
            v = parse_owl_literal(a[2])
            if dpe == "owl:bottomDataProperty":
                return True
            if dpe == "owl:topDataProperty":
                return False
            return v not in self.interp.data_prop_d[x]

        raise CannotEvaluateError("unsupported_axiom", h)


# ---------------------------------------------------------------------------
# Full-AST support validation (runs before evaluating any axiom)
# ---------------------------------------------------------------------------

_SUPPORTED_CLASSES = frozenset({":A", ":B", "owl:Thing", "owl:Nothing"})
_SUPPORTED_OBJ_PROPS = frozenset({":r", ":s", "owl:topObjectProperty", "owl:bottomObjectProperty"})
_SUPPORTED_DATA_PROPS = frozenset({":d", "owl:topDataProperty", "owl:bottomDataProperty"})
_SUPPORTED_INDIVIDUALS = frozenset({":a", ":b"})


def _validate_ind(tok: Any) -> None:
    if not (isinstance(tok, str) and tok in _SUPPORTED_INDIVIDUALS):
        raise CannotEvaluateError("unsupported_individual", repr(tok))


def _validate_nonneg_int(tok: Any) -> None:
    if not (isinstance(tok, str) and tok.isdigit()):
        raise CannotEvaluateError("invalid_cardinality", repr(tok))


def _validate_ope(node: Any) -> None:
    if isinstance(node, str):
        if node not in _SUPPORTED_OBJ_PROPS:
            raise CannotEvaluateError("unsupported_object_property", node)
        return
    if isinstance(node, OFNNode) and node.head == "ObjectInverseOf" and len(node.args) == 1:
        _validate_ope(node.args[0])
        return
    raise CannotEvaluateError("unsupported_object_property_expr", format_ofn_node(node))


def _validate_dpe(node: Any) -> None:
    if not (isinstance(node, str) and node in _SUPPORTED_DATA_PROPS):
        raise CannotEvaluateError("unsupported_data_property", format_ofn_node(node))


def _validate_ce(node: Any, dt_system: DatatypeSystem) -> None:
    if isinstance(node, str):
        if node not in _SUPPORTED_CLASSES:
            raise CannotEvaluateError("unsupported_class", node)
        return
    if not isinstance(node, OFNNode):
        raise CannotEvaluateError("invalid_class_expr", repr(node))
    h, a = node.head, node.args
    if h in ("ObjectIntersectionOf", "ObjectUnionOf") and len(a) >= 1:
        for sub in a:
            _validate_ce(sub, dt_system)
        return
    if h == "ObjectComplementOf" and len(a) == 1:
        _validate_ce(a[0], dt_system)
        return
    if h == "ObjectOneOf" and len(a) >= 1:
        for tok in a:
            _validate_ind(tok)
        return
    if h in ("ObjectSomeValuesFrom", "ObjectAllValuesFrom") and len(a) == 2:
        _validate_ope(a[0])
        _validate_ce(a[1], dt_system)
        return
    if h == "ObjectHasValue" and len(a) == 2:
        _validate_ope(a[0])
        _validate_ind(a[1])
        return
    if h == "ObjectHasSelf" and len(a) == 1:
        _validate_ope(a[0])
        return
    if h in ("ObjectMinCardinality", "ObjectMaxCardinality", "ObjectExactCardinality") and len(a) in (2, 3):
        _validate_nonneg_int(a[0])
        _validate_ope(a[1])
        if len(a) == 3:
            _validate_ce(a[2], dt_system)
        return
    if h in ("DataSomeValuesFrom", "DataAllValuesFrom") and len(a) == 2:
        _validate_dpe(a[0])
        dt_system.eval_data_range(a[1])
        return
    if h == "DataHasValue" and len(a) == 2:
        _validate_dpe(a[0])
        parse_owl_literal(a[1])
        return
    if h in ("DataMinCardinality", "DataMaxCardinality", "DataExactCardinality") and len(a) in (2, 3):
        _validate_nonneg_int(a[0])
        _validate_dpe(a[1])
        if len(a) == 3:
            dt_system.eval_data_range(a[2])
        return
    raise CannotEvaluateError("unsupported_class_expr", h)


def _validate_axiom(ax: OFNNode, dt_system: DatatypeSystem) -> None:
    h = ax.head
    a = _strip_leading_annotations(ax.args)
    if h == "SubClassOf" and len(a) == 2:
        _validate_ce(a[0], dt_system)
        _validate_ce(a[1], dt_system)
        return
    if h in ("EquivalentClasses", "DisjointClasses") and len(a) >= 2:
        for sub in a:
            _validate_ce(sub, dt_system)
        return
    if h == "DisjointUnion" and len(a) >= 3:
        for sub in a:
            _validate_ce(sub, dt_system)
        return
    if h == "SubObjectPropertyOf" and len(a) == 2:
        if isinstance(a[0], OFNNode) and a[0].head == "ObjectPropertyChain":
            if not a[0].args:
                raise CannotEvaluateError("empty_object_property_chain")
            for sub in a[0].args:
                _validate_ope(sub)
        else:
            _validate_ope(a[0])
        _validate_ope(a[1])
        return
    if h in ("EquivalentObjectProperties", "DisjointObjectProperties") and len(a) >= 2:
        for sub in a:
            _validate_ope(sub)
        return
    if h == "InverseObjectProperties" and len(a) == 2:
        _validate_ope(a[0])
        _validate_ope(a[1])
        return
    if h in ("ObjectPropertyDomain", "ObjectPropertyRange") and len(a) == 2:
        _validate_ope(a[0])
        _validate_ce(a[1], dt_system)
        return
    if (
        h
        in (
            "FunctionalObjectProperty",
            "InverseFunctionalObjectProperty",
            "ReflexiveObjectProperty",
            "IrreflexiveObjectProperty",
            "SymmetricObjectProperty",
            "AsymmetricObjectProperty",
            "TransitiveObjectProperty",
        )
        and len(a) == 1
    ):
        _validate_ope(a[0])
        return
    if h == "SubDataPropertyOf" and len(a) == 2:
        _validate_dpe(a[0])
        _validate_dpe(a[1])
        return
    if h in ("EquivalentDataProperties", "DisjointDataProperties") and len(a) >= 2:
        for sub in a:
            _validate_dpe(sub)
        return
    if h == "DataPropertyDomain" and len(a) == 2:
        _validate_dpe(a[0])
        _validate_ce(a[1], dt_system)
        return
    if h == "DataPropertyRange" and len(a) == 2:
        _validate_dpe(a[0])
        dt_system.eval_data_range(a[1])
        return
    if h == "FunctionalDataProperty" and len(a) == 1:
        _validate_dpe(a[0])
        return
    if h == "DatatypeDefinition" and len(a) == 2:
        dt_system.eval_data_range(a[0])
        dt_system.eval_data_range(a[1])
        return
    if h == "HasKey" and len(a) == 3 and isinstance(a[1], list) and isinstance(a[2], list):
        _validate_ce(a[0], dt_system)
        for ope in a[1]:
            _validate_ope(ope)
        for dpe in a[2]:
            _validate_dpe(dpe)
        return
    if h in ("SameIndividual", "DifferentIndividuals") and len(a) >= 2:
        for sub in a:
            _validate_ind(sub)
        return
    if h == "ClassAssertion" and len(a) == 2:
        _validate_ce(a[0], dt_system)
        _validate_ind(a[1])
        return
    if h in ("ObjectPropertyAssertion", "NegativeObjectPropertyAssertion") and len(a) == 3:
        _validate_ope(a[0])
        _validate_ind(a[1])
        _validate_ind(a[2])
        return
    if h in ("DataPropertyAssertion", "NegativeDataPropertyAssertion") and len(a) == 3:
        _validate_dpe(a[0])
        _validate_ind(a[1])
        parse_owl_literal(a[2])
        return
    raise CannotEvaluateError("unsupported_axiom", h)


def validate_ontologies_support(
    premise: ParsedOntology,
    non_conclusion: ParsedOntology | None = None,
) -> None:
    """Validate every axiom in premise and non-conclusion before evaluating any."""
    int_pts: set[int] = set()
    str_vals: set[str] = set()
    for ax in premise.axioms:
        _collect_literal_points(ax, int_pts, str_vals)
    if non_conclusion is not None:
        for ax in non_conclusion.axioms:
            _collect_literal_points(ax, int_pts, str_vals)
    dt_system = DatatypeSystem(int_pts, str_vals, premise.datatype_defs)
    for ax in premise.axioms:
        _validate_axiom(ax, dt_system)
    if non_conclusion is not None:
        for ax in non_conclusion.axioms:
            _validate_axiom(ax, dt_system)


# ---------------------------------------------------------------------------
# Public evaluation entry point
# ---------------------------------------------------------------------------


def evaluate_parsed(
    test_type: str,
    premise: ParsedOntology,
    model_text: str,
    non_conclusion: ParsedOntology | None = None,
) -> EvaluationResult:
    try:
        if test_type not in ("ConsistencyTest", "NegativeEntailmentTest"):
            raise CannotEvaluateError("unsupported_test_type", test_type)
        if test_type == "NegativeEntailmentTest":
            if non_conclusion is None or not non_conclusion.axioms:
                raise CannotEvaluateError("missing_non_conclusion")
        validate_ontologies_support(premise, non_conclusion)
        model = parse_tff_model(model_text)
        interp = realize_interpretation(model, premise, non_conclusion)
        ev = DirectSemanticsEvaluator(interp)
        for ax in premise.axioms:
            if not ev.check_axiom(ax):
                raise RefutedError("premise_axiom_violated", format_ofn_node(ax))
        if test_type == "NegativeEntailmentTest":
            assert non_conclusion is not None
            if all(ev.check_axiom(ax) for ax in non_conclusion.axioms):
                raise RefutedError(
                    "non_conclusion_satisfied",
                    "; ".join(format_ofn_node(ax) for ax in non_conclusion.axioms),
                )
        return EvaluationResult("confirmed", "ok", interp)
    except RefutedError as err:
        msg = f"{err.group}: {err.detail}" if err.detail else err.group
        return EvaluationResult("refuted", msg, None)
    except CannotEvaluateError as err:
        msg = f"{err.group}: {err.detail}" if err.detail else err.group
        return EvaluationResult("cannot_evaluate", msg, None)


def evaluate_test(
    test_type: str,
    premise_ofn: str,
    model_text: str,
    non_conclusion_ofn: str | None = None,
) -> EvaluationResult:
    try:
        premise = parse_ofn_ontology(premise_ofn)
        non_conc = parse_ofn_ontology(non_conclusion_ofn) if non_conclusion_ofn is not None else None
    except CannotEvaluateError as err:
        msg = f"{err.group}: {err.detail}" if err.detail else err.group
        return EvaluationResult("cannot_evaluate", msg, None)
    return evaluate_parsed(test_type, premise, model_text, non_conc)


# ---------------------------------------------------------------------------
# Human-readable OWL model formatting
# ---------------------------------------------------------------------------


def format_interpretation_owl(interp: OWLInterpretation, premise: ParsedOntology) -> str:
    obj_names = {raw: f"o{i}" for i, raw in enumerate(interp.obj_domain, 1)}
    dom_str = "{" + ", ".join(obj_names[e] for e in interp.obj_domain) + "}"
    lines = [f"Delta_I = {dom_str} (|Delta_I| = {len(interp.obj_domain)})"]
    lines.append(
        "Individuals: "
        + ", ".join(f"{k} = {obj_names[interp.individuals[k]]}" for k in sorted(interp.individuals))
    )
    lines.append(
        "Classes: "
        + ", ".join(
            f"{k} = {{{', '.join(obj_names[x] for x in interp.obj_domain if x in interp.classes[k])}}}"
            for k in (":A", ":B")
        )
    )
    op_parts = []
    for p in (":r", ":s"):
        pairs = [
            f"({obj_names[x]}, {obj_names[y]})"
            for x in interp.obj_domain
            for y in interp.obj_domain
            if y in interp.obj_props[p][x]
        ]
        op_parts.append(f"{p} = {{{', '.join(pairs)}}}")
    lines.append("ObjectProperties: " + ", ".join(op_parts))
    d_pairs = [
        f"({obj_names[x]}, {v.format_owl()})"
        for x in interp.obj_domain
        for v in sorted(interp.data_prop_d[x], key=lambda dv: (dv.kind, str(dv.value)))
    ]
    lines.append(f"DataProperty :d = {{{', '.join(d_pairs)}}}")
    if ":dt" in premise.datatype_defs:
        lines.append(f"Defined datatype :dt = {format_ofn_node(premise.datatype_defs[':dt'])}")
    if interp.data_realization:
        real_str = ", ".join(
            f"{k} -> {v.format_owl()}" for k, v in interp.data_realization.items()
        )
        lines.append(f"Realized data values ({len(interp.data_realization)}): {real_str}")
    return "\n".join(lines)


# ---------------------------------------------------------------------------
# W3C Conformance Test Manifest streaming parser
# ---------------------------------------------------------------------------

_DPA_RE = re.compile(r'^DataPropertyAssertion\(([^ ]+) :([^ ]+) "((?:\\.|[^"\\])*)"\^\^xsd:string\)$')
_UNESC_RE = re.compile(r"\\(.)")


@dataclasses.dataclass(frozen=True)
class ManifestTest:
    test_id: str
    test_type: str
    tier: str
    ontology_id: str
    class_label: str
    question: str
    evidence_status: str
    evidence_path: str
    premise_ofn: str
    non_conclusion_ofn: str | None


def iter_manifest_model_tests(manifest_path: str | os.PathLike[str]) -> Iterator[ManifestTest]:
    cur: dict[str, str] | None = None

    def flush(d: dict[str, str]) -> ManifestTest | None:
        if d.get("suite:evidenceStatus") != "model-found":
            return None
        ttype = d.get("type", "")
        if ttype.startswith("test:"):
            ttype = ttype[len("test:") :]
        return ManifestTest(
            test_id=d["id"],
            test_type=ttype,
            tier=d.get("suite:tier", ""),
            ontology_id=d.get("suite:ontologyId", ""),
            class_label=d.get("suite:classLabel", ""),
            question=d.get("suite:question", ""),
            evidence_status=d.get("suite:evidenceStatus", ""),
            evidence_path=d.get("suite:evidencePath", ""),
            premise_ofn=d.get("test:fsPremiseOntology", ""),
            non_conclusion_ofn=d.get("test:fsNonConclusionOntology"),
        )

    with open(manifest_path, "r", encoding="utf-8") as fh:
        for line in fh:
            s = line.strip()
            if s.startswith("Declaration(NamedIndividual(:"):
                if cur is not None:
                    mt = flush(cur)
                    if mt is not None:
                        yield mt
                cur = {"id": s[len("Declaration(NamedIndividual(:") : -2]}
            elif cur is not None:
                if s.startswith("ClassAssertion(test:"):
                    cur["type"] = s.split("(", 1)[1].split()[0]
                elif s.startswith("DataPropertyAssertion("):
                    m = _DPA_RE.match(s)
                    if m:
                        prop, _tid, raw = m.groups()
                        cur[prop] = _UNESC_RE.sub(r"\1", raw)
        if cur is not None:
            mt = flush(cur)
            if mt is not None:
                yield mt


# ---------------------------------------------------------------------------
# Mutation sanity-check proposer (uses evaluator routines; not independent)
# ---------------------------------------------------------------------------


def _flip_tff_literal(model_text: str, pred: str, args: tuple[str, ...]) -> tuple[str, str] | None:
    """Flip one ground literal for pred(*args) inside the printed TFF text."""
    # Match quoted or unquoted domain atoms as written in the TFF file
    def pat_atom(a: str) -> str:
        return rf"(?:'{re.escape(a)}'|{re.escape(a)})"

    arg_pat = ",".join(pat_atom(a) for a in args)
    lit_re = re.compile(rf"(?<!\w)(~?){re.escape(pred)}\({arg_pat}\)")
    m = lit_re.search(model_text)
    if not m:
        return None
    orig = m.group(0)
    mutated = orig[1:] if orig.startswith("~") else "~" + orig
    new_text = model_text[: m.start()] + mutated + model_text[m.end() :]
    return new_text, f"{orig} -> {mutated}"


def _replace_tff_const(model_text: str, sym: str, new_elem: str) -> tuple[str, str] | None:
    """Reassign one constant definition sym = old_elem to sym = new_elem in TFF text."""
    c_re = re.compile(rf"(tff\({re.escape(sym)}_definition,axiom,{re.escape(sym)}\s*=\s*)('[^']*'|[A-Za-z0-9_$]+)(\)\.)")
    m = c_re.search(model_text)
    if not m:
        return None
    old_tok = m.group(2)
    new_tok = f"'{new_elem}'" if "$" in new_elem else new_elem
    if _norm_atom(old_tok) == new_elem:
        return None
    new_text = model_text[: m.start(2)] + new_tok + model_text[m.end(2) :]
    return new_text, f"{sym} = {old_tok} -> {sym} = {new_tok}"


def _propose_semantic_mutation(
    test: ManifestTest,
    premise: ParsedOntology,
    non_conc: ParsedOntology | None,
    model_text: str,
    model: PrintedModel,
    interp: OWLInterpretation,
) -> tuple[str, str, str] | None:
    """Propose ONE single-fact TFF mutation for a mutation sanity check.

    Uses the evaluator's own routines (DirectSemanticsEvaluator, DatatypeSystem,
    parse_owl_literal) to pick a single ground fact that a conclusion witness or
    premise axiom depends on; this is therefore a sanity check of the evaluator,
    not an independent validation. Returns (mutated_tff_text, mutation_desc,
    rationale) or None if no single-fact pattern matches.
    """
    ev = DirectSemanticsEvaluator(interp)

    # 1. For NegativeEntailmentTest, try mutating a single witness of the false non-conclusion
    if test.test_type == "NegativeEntailmentTest" and non_conc is not None and len(non_conc.axioms) == 1:
        cax = non_conc.axioms[0]
        if cax.head == "ClassAssertion" and len(cax.args) == 2:
            cls_name, ind_name = cax.args
            pred = "c_A" if cls_name == ":A" else "c_B"
            if pred in model.predicates:
                x = interp.individuals[ind_name]
                res = _flip_tff_literal(model_text, pred, (x,))
                if res:
                    return res[0], res[1], f"conclusion {format_ofn_node(cax)} depends on {ind_name} not in {cls_name}"
        elif cax.head == "SubClassOf" and len(cax.args) == 2:
            lhs, rhs = cax.args
            witnesses = list(ev.eval_ce(lhs) - ev.eval_ce(rhs))
            if len(witnesses) == 1:
                w = witnesses[0]
                if rhs in (":A", ":B"):
                    pred = "c_A" if rhs == ":A" else "c_B"
                    if pred in model.predicates:
                        res = _flip_tff_literal(model_text, pred, (w,))
                        if res:
                            return res[0], res[1], f"sole witness {w} of {format_ofn_node(cax)} failing"
                if lhs in (":A", ":B"):
                    pred = "c_A" if lhs == ":A" else "c_B"
                    if pred in model.predicates:
                        res = _flip_tff_literal(model_text, pred, (w,))
                        if res:
                            return res[0], res[1], f"sole witness {w} of {format_ofn_node(cax)} failing"

    # 2. Target a single ground fact directly constrained by a premise axiom
    obj_dom = interp.obj_domain
    for ax in premise.axioms:
        h = ax.head
        a = _strip_leading_annotations(ax.args)
        if h == "DifferentIndividuals" and len(a) == 2:
            res = _replace_tff_const(model_text, "i_b", interp.individuals[":a"])
            if res:
                return res[0], res[1], f"premise {format_ofn_node(ax)} requires :a != :b"
        if h == "SameIndividual" and len(a) == 2 and len(obj_dom) >= 2:
            other = next(e for e in obj_dom if e != interp.individuals[":a"])
            res = _replace_tff_const(model_text, "i_b", other)
            if res:
                return res[0], res[1], f"premise {format_ofn_node(ax)} requires :a = :b"
        if h == "ClassAssertion" and a[0] in (":A", ":B"):
            pred = "c_A" if a[0] == ":A" else "c_B"
            if pred in model.predicates:
                res = _flip_tff_literal(model_text, pred, (interp.individuals[a[1]],))
                if res:
                    return res[0], res[1], f"premise {format_ofn_node(ax)}"
        if h in ("ObjectPropertyAssertion", "NegativeObjectPropertyAssertion"):
            ope = a[0]
            inv = isinstance(ope, OFNNode) and ope.head == "ObjectInverseOf" and len(ope.args) == 1
            base = ope.args[0] if inv else ope
            if base in (":r", ":s"):
                pred = "p_r" if base == ":r" else "p_s"
                if pred in model.predicates:
                    x, y = interp.individuals[a[1]], interp.individuals[a[2]]
                    pair = (y, x) if inv else (x, y)
                    res = _flip_tff_literal(model_text, pred, pair)
                    if res:
                        return res[0], res[1], f"premise {format_ofn_node(ax)}"
        if h in ("DataPropertyAssertion", "NegativeDataPropertyAssertion") and a[0] == ":d" and "dp_d" in model.predicates:
            lit_val = parse_owl_literal(a[2])
            u = next((k for k, v in interp.data_realization.items() if v == lit_val), None)
            if u is not None:
                res = _flip_tff_literal(model_text, "dp_d", (interp.individuals[a[1]], u))
                if res:
                    return res[0], res[1], f"premise {format_ofn_node(ax)}"
        if h in ("ReflexiveObjectProperty", "IrreflexiveObjectProperty", "AsymmetricObjectProperty"):
            ope = a[0]
            base = ope.args[0] if isinstance(ope, OFNNode) and ope.head == "ObjectInverseOf" and len(ope.args) == 1 else ope
            if base in (":r", ":s"):
                pred = "p_r" if base == ":r" else "p_s"
                if pred in model.predicates:
                    res = _flip_tff_literal(model_text, pred, (obj_dom[0], obj_dom[0]))
                    if res:
                        return res[0], res[1], f"premise {format_ofn_node(ax)}"
        if h == "SymmetricObjectProperty" and len(obj_dom) >= 2:
            ope = a[0]
            base = ope.args[0] if isinstance(ope, OFNNode) and ope.head == "ObjectInverseOf" and len(ope.args) == 1 else ope
            if base in (":r", ":s"):
                pred = "p_r" if base == ":r" else "p_s"
                if pred in model.predicates:
                    res = _flip_tff_literal(model_text, pred, (obj_dom[0], obj_dom[1]))
                    if res:
                        return res[0], res[1], f"premise {format_ofn_node(ax)} couples (o1,o2) and (o2,o1)"
        if h == "FunctionalObjectProperty" and a[0] in (":r", ":s") and len(obj_dom) >= 2:
            pred = "p_r" if a[0] == ":r" else "p_s"
            if pred in model.predicates:
                for x in obj_dom:
                    succs = interp.obj_props[a[0]][x]
                    if len(succs) == 1:
                        y2 = next(y for y in obj_dom if y not in succs)
                        res = _flip_tff_literal(model_text, pred, (x, y2))
                        if res:
                            return res[0], res[1], f"premise {format_ofn_node(ax)} caps out-degree at 1"
        if h == "InverseFunctionalObjectProperty" and a[0] in (":r", ":s") and len(obj_dom) >= 2:
            pred = "p_r" if a[0] == ":r" else "p_s"
            if pred in model.predicates:
                for y in obj_dom:
                    preds_y = [x for x in obj_dom if y in interp.obj_props[a[0]][x]]
                    if len(preds_y) == 1:
                        x2 = next(x for x in obj_dom if x != preds_y[0])
                        res = _flip_tff_literal(model_text, pred, (x2, y))
                        if res:
                            return res[0], res[1], f"premise {format_ofn_node(ax)} caps in-degree at 1"
        if h == "FunctionalDataProperty" and a[0] == ":d" and "dp_d" in model.predicates and "dat" in model.domains:
            for x in obj_dom:
                vals = interp.data_prop_d[x]
                if len(vals) == 1:
                    u2 = next(u for u, v in interp.data_realization.items() if v not in vals)
                    res = _flip_tff_literal(model_text, "dp_d", (x, u2))
                    if res:
                        return res[0], res[1], f"premise {format_ofn_node(ax)} caps :d values per individual at 1"
        if h == "DataPropertyRange" and a[0] == ":d" and "dp_d" in model.predicates and "dat" in model.domains:
            dr_atoms = interp.dt_system.eval_data_range(a[1])
            bad_u = next(
                (u for u, v in interp.data_realization.items() if interp.dt_system.atom_of(v) not in dr_atoms),
                None,
            )
            if bad_u is not None:
                res = _flip_tff_literal(model_text, "dp_d", (obj_dom[0], bad_u))
                if res:
                    return res[0], res[1], f"premise {format_ofn_node(ax)} forbids out-of-range value {interp.data_realization[bad_u].format_owl()}"
        if h == "DataPropertyDomain" and a[0] == ":d" and "dp_d" in model.predicates and "dat" in model.domains:
            ce = ev.eval_ce(a[1])
            out_x = next((x for x in obj_dom if x not in ce), None)
            if out_x is not None:
                res = _flip_tff_literal(model_text, "dp_d", (out_x, model.domains["dat"][0]))
                if res:
                    return res[0], res[1], f"premise {format_ofn_node(ax)} forbids :d on individual outside domain"
        if h in ("ObjectPropertyDomain", "ObjectPropertyRange"):
            ope = a[0]
            inv = isinstance(ope, OFNNode) and ope.head == "ObjectInverseOf" and len(ope.args) == 1
            base = ope.args[0] if inv else ope
            if base in (":r", ":s") and base not in format_ofn_node(a[1]):
                pred = "p_r" if base == ":r" else "p_s"
                ce = ev.eval_ce(a[1])
                out_e = next((e for e in obj_dom if e not in ce), None)
                if pred in model.predicates and out_e is not None:
                    constrain_first = (h == "ObjectPropertyDomain") != inv
                    pair = (out_e, obj_dom[0]) if constrain_first else (obj_dom[0], out_e)
                    res = _flip_tff_literal(model_text, pred, pair)
                    if res:
                        return res[0], res[1], f"premise {format_ofn_node(ax)} forbids {base} incident on element outside class"
        if h == "SubDataPropertyOf" and a[0] == ":d" and a[1] == "owl:bottomDataProperty" and "dp_d" in model.predicates and "dat" in model.domains:
            res = _flip_tff_literal(model_text, "dp_d", (obj_dom[0], model.domains["dat"][0]))
            if res:
                return res[0], res[1], f"premise {format_ofn_node(ax)} requires :d empty"
        if h == "EquivalentDataProperties" and set(a) == {":d", "owl:bottomDataProperty"} and "dp_d" in model.predicates and "dat" in model.domains:
            res = _flip_tff_literal(model_text, "dp_d", (obj_dom[0], model.domains["dat"][0]))
            if res:
                return res[0], res[1], f"premise {format_ofn_node(ax)} requires :d empty"
        if h == "DisjointDataProperties" and ":d" in a and ("owl:topDataProperty" in a or a.count(":d") >= 2) and "dp_d" in model.predicates and "dat" in model.domains:
            res = _flip_tff_literal(model_text, "dp_d", (obj_dom[0], model.domains["dat"][0]))
            if res:
                return res[0], res[1], f"premise {format_ofn_node(ax)} requires :d empty"
        if h == "DatatypeDefinition" and "dt_def_dt" in model.predicates and "dat" in model.domains:
            res = _flip_tff_literal(model_text, "dt_def_dt", (model.domains["dat"][0],))
            if res:
                return res[0], res[1], f"premise {format_ofn_node(ax)} fixes :dt extension"
        if h in ("SubClassOf", "EquivalentClasses", "DisjointUnion", "DisjointClasses"):
            for cand_cls, pred in ((":A", "c_A"), (":B", "c_B")):
                if cand_cls in a and pred in model.predicates:
                    if h == "DisjointUnion" and a[0] == cand_cls and all(cand_cls not in format_ofn_node(sub) for sub in a[1:]):
                        res = _flip_tff_literal(model_text, pred, (obj_dom[0],))
                        if res:
                            return res[0], res[1], f"premise {format_ofn_node(ax)} fixes {cand_cls} extension"
                    if h == "EquivalentClasses" and len(a) == 2:
                        other = a[1] if a[0] == cand_cls else a[0]
                        if cand_cls not in format_ofn_node(other):
                            res = _flip_tff_literal(model_text, pred, (obj_dom[0],))
                            if res:
                                return res[0], res[1], f"premise {format_ofn_node(ax)} equates {cand_cls} extension"
                    if h == "SubClassOf":
                        lhs_s, rhs_s = ev.eval_ce(a[0]), ev.eval_ce(a[1])
                        if a[0] == cand_cls and cand_cls not in format_ofn_node(a[1]):
                            out_x = next((x for x in obj_dom if x not in rhs_s), None)
                            if out_x is not None:
                                res = _flip_tff_literal(model_text, pred, (out_x,))
                                if res:
                                    return res[0], res[1], f"premise {format_ofn_node(ax)} forbids {out_x} in {cand_cls}"
                        elif a[1] == cand_cls and lhs_s and cand_cls not in format_ofn_node(a[0]):
                            in_x = next(iter(lhs_s))
                            res = _flip_tff_literal(model_text, pred, (in_x,))
                            if res:
                                return res[0], res[1], f"premise {format_ofn_node(ax)} requires {in_x} in {cand_cls}"
                    if h == "DisjointClasses":
                        other_ce = a[1] if a[0] == cand_cls else a[0]
                        if cand_cls not in format_ofn_node(other_ce):
                            other_s = ev.eval_ce(other_ce)
                            if other_s:
                                in_x = next(iter(other_s))
                                res = _flip_tff_literal(model_text, pred, (in_x,))
                                if res:
                                    return res[0], res[1], f"premise {format_ofn_node(ax)} forbids overlap with {cand_cls}"
        if h == "SubObjectPropertyOf" and len(a) == 2 and not (isinstance(a[0], OFNNode) and a[0].head == "ObjectPropertyChain"):
            if a[0] != a[1]:
                r1 = ev.eval_ope(a[0])
                r2 = ev.eval_ope(a[1])
                if a[0] in (":r", ":s"):
                    pred = "p_r" if a[0] == ":r" else "p_s"
                    same_base = a[0] in format_ofn_node(a[1])
                    missing = next(
                        ((x, y) for x in obj_dom for y in obj_dom if y not in r2[x] and (not same_base or x != y)),
                        None,
                    )
                    if pred in model.predicates and missing is not None:
                        res = _flip_tff_literal(model_text, pred, missing)
                        if res:
                            return res[0], res[1], f"premise {format_ofn_node(ax)} forbids pair {missing} in {a[0]}"
                if a[1] in (":r", ":s"):
                    pred = "p_r" if a[1] == ":r" else "p_s"
                    same_base = a[1] in format_ofn_node(a[0])
                    present = next(
                        ((x, y) for x in obj_dom for y in r1[x] if not same_base or x != y),
                        None,
                    )
                    if pred in model.predicates and present is not None:
                        res = _flip_tff_literal(model_text, pred, present)
                        if res:
                            return res[0], res[1], f"premise {format_ofn_node(ax)} requires pair {present} in {a[1]}"
        if h in ("EquivalentObjectProperties", "InverseObjectProperties") and len(a) == 2:
            if h == "EquivalentObjectProperties" and a[0] != a[1]:
                for cand_p, pred in ((":r", "p_r"), (":s", "p_s")):
                    if cand_p in a and pred in model.predicates:
                        other = a[1] if a[0] == cand_p else a[0]
                        if cand_p not in format_ofn_node(other):
                            res = _flip_tff_literal(model_text, pred, (obj_dom[0], obj_dom[0]))
                            if res:
                                return res[0], res[1], f"premise {format_ofn_node(ax)} couples {cand_p}"
                        elif len(obj_dom) >= 2:
                            res = _flip_tff_literal(model_text, pred, (obj_dom[0], obj_dom[1]))
                            if res:
                                return res[0], res[1], f"premise {format_ofn_node(ax)} forces symmetry of {cand_p}"
            if h == "InverseObjectProperties":
                for cand_p, pred in ((":r", "p_r"), (":s", "p_s")):
                    if cand_p in a and pred in model.predicates:
                        other = a[1] if a[0] == cand_p else a[0]
                        if other == OFNNode("ObjectInverseOf", (cand_p,)):
                            continue  # InverseObjectProperties(:r ObjectInverseOf(:r)) is a tautology
                        if cand_p not in format_ofn_node(other):
                            res = _flip_tff_literal(model_text, pred, (obj_dom[0], obj_dom[0]))
                            if res:
                                return res[0], res[1], f"premise {format_ofn_node(ax)} couples {cand_p}"
                        elif len(obj_dom) >= 2:
                            res = _flip_tff_literal(model_text, pred, (obj_dom[0], obj_dom[1]))
                            if res:
                                return res[0], res[1], f"premise {format_ofn_node(ax)} forces symmetry of {cand_p}"
        if h == "DisjointObjectProperties" and len(a) == 2:
            if a[0] == a[1] and a[0] in (":r", ":s"):
                pred = "p_r" if a[0] == ":r" else "p_s"
                if pred in model.predicates:
                    res = _flip_tff_literal(model_text, pred, (obj_dom[0], obj_dom[0]))
                    if res:
                        return res[0], res[1], f"premise {format_ofn_node(ax)} forces {a[0]} empty"
            for idx_p in (0, 1):
                if a[idx_p] in (":r", ":s"):
                    pred = "p_r" if a[idx_p] == ":r" else "p_s"
                    other_rel = ev.eval_ope(a[1 - idx_p])
                    pair = next(((x, y) for x in obj_dom for y in other_rel[x]), None)
                    if pred in model.predicates and pair is not None:
                        res = _flip_tff_literal(model_text, pred, pair)
                        if res:
                            return res[0], res[1], f"premise {format_ofn_node(ax)} forbids shared pair {pair}"
        if h == "HasKey" and len(a) == 3 and isinstance(a[1], list) and isinstance(a[2], list):
            # If :a != :b are both in CE and share all keys except one :d or :r/:s edge, add that single edge
            xa, xb = interp.individuals[":a"], interp.individuals[":b"]
            ce = ev.eval_ce(a[0])
            if xa != xb and xa in ce and xb in ce and len(a[1]) == 1 and len(a[2]) == 0:
                ope = a[1][0]
                inv = isinstance(ope, OFNNode) and ope.head == "ObjectInverseOf" and len(ope.args) == 1
                base = ope.args[0] if inv else ope
                if base in (":r", ":s"):
                    pred = "p_r" if base == ":r" else "p_s"
                    rel = ev.eval_ope(ope)
                    named_set = frozenset({xa, xb})
                    # If xa already links to a named target z that xb does not, add (xb, z)
                    for src, dst in ((xa, xb), (xb, xa)):
                        shared_cand = next((z for z in rel[src] & named_set if z not in rel[dst]), None)
                        if shared_cand is not None and pred in model.predicates:
                            pair = (shared_cand, dst) if inv else (dst, shared_cand)
                            res = _flip_tff_literal(model_text, pred, pair)
                            if res:
                                return res[0], res[1], f"premise {format_ofn_node(ax)} forbids distinct :a, :b sharing named key target {shared_cand}"

    # 3. Fallback for data-sorted models: flip datatype map membership of 0 (lit_int_0)
    if "dat" in model.domains and "dt_integer" in model.predicates:
        u0 = model.constants.get("lit_int_0")
        if u0 is not None:
            res = _flip_tff_literal(model_text, "dt_integer", (u0,))
            if res:
                return res[0], res[1], "OWL 2 datatype map requires lit_int_0 (0) to belong to xsd:integer"

    return None


# ---------------------------------------------------------------------------
# CLI runners for Proofs 1, 2, 3
# ---------------------------------------------------------------------------


def _resolve_gold_manifests(export_dir: pathlib.Path) -> list[pathlib.Path]:
    manifests_dir = export_dir / "manifests"
    split = [manifests_dir / "gold-counterexample.ofn", manifests_dir / "gold-coverage.ofn"]
    if all(p.is_file() for p in split):
        return split
    return [manifests_dir / "gold.ofn"]


def _iter_export_model_tests(export_dir: pathlib.Path) -> Iterator[ManifestTest]:
    for mpath in _resolve_gold_manifests(export_dir):
        yield from iter_manifest_model_tests(mpath)


def run_corpus(export_dir: pathlib.Path, out_dir: pathlib.Path | None = None) -> int:
    t0 = time.perf_counter()
    premise_cache: dict[tuple[str, str], ParsedOntology] = {}
    conc_cache: dict[str, ParsedOntology] = {}

    counts = collections.Counter()
    reason_groups: dict[str, collections.Counter[str]] = {
        "refuted": collections.Counter(),
        "cannot_evaluate": collections.Counter(),
    }
    non_confirmed_rows: list[tuple[str, str, str, str]] = []
    all_rows: list[tuple[str, str, str]] = []
    tier_counts: collections.Counter[tuple[str, str]] = collections.Counter()
    type_counts: collections.Counter[tuple[str, str]] = collections.Counter()

    total = 0
    for mt in _iter_export_model_tests(export_dir):
        total += 1
        okey = (mt.tier, mt.ontology_id)
        try:
            prem = premise_cache.get(okey)
            if prem is None:
                prem = parse_ofn_ontology(mt.premise_ofn)
                premise_cache[okey] = prem
            nconc: ParsedOntology | None = None
            if mt.non_conclusion_ofn is not None:
                nconc = conc_cache.get(mt.non_conclusion_ofn)
                if nconc is None:
                    nconc = parse_ofn_ontology(mt.non_conclusion_ofn)
                    conc_cache[mt.non_conclusion_ofn] = nconc
        except CannotEvaluateError as err:
            res = EvaluationResult("cannot_evaluate", f"{err.group}: {err.detail}" if err.detail else err.group)
        else:
            ev_path = export_dir / mt.evidence_path
            if not ev_path.is_file():
                res = EvaluationResult("cannot_evaluate", f"missing_evidence_file: {mt.evidence_path}")
            else:
                model_text = ev_path.read_text(encoding="utf-8")
                res = evaluate_parsed(mt.test_type, prem, model_text, nconc)

        counts[res.verdict] += 1
        tier_counts[(mt.tier, res.verdict)] += 1
        type_counts[(mt.test_type, res.verdict)] += 1
        grp = "ok" if res.verdict == "confirmed" else res.reason.split(":", 1)[0].strip()
        all_rows.append((mt.test_id, res.verdict, grp))
        if res.verdict != "confirmed":
            reason_groups[res.verdict][grp] += 1
            non_confirmed_rows.append((mt.test_id, res.verdict, grp, res.reason))

    elapsed = time.perf_counter() - t0
    summary_lines = [
        f"Total model-evidence tests evaluated: {total}",
        f"confirmed:       {counts['confirmed']}",
        f"refuted:         {counts['refuted']}",
        f"cannot_evaluate: {counts['cannot_evaluate']}",
        f"Elapsed:         {elapsed:.2f}s",
        "",
        "By tier:",
        *[f"  {tier}\t{verdict}\t{n}" for (tier, verdict), n in sorted(tier_counts.items())],
        "",
        "By test type:",
        *[f"  {tt}\t{verdict}\t{n}" for (tt, verdict), n in sorted(type_counts.items())],
    ]
    for v in ("refuted", "cannot_evaluate"):
        summary_lines.append("")
        summary_lines.append(f"Reasons for {v}:")
        if not reason_groups[v]:
            summary_lines.append("  (none)")
        else:
            for grp, n in reason_groups[v].most_common():
                summary_lines.append(f"  {grp}: {n}")

    summary_text = "\n".join(summary_lines) + "\n"
    print(summary_text, end="")

    if out_dir is not None:
        out_dir.mkdir(parents=True, exist_ok=True)
        (out_dir / "proof1-summary.txt").write_text(summary_text, encoding="utf-8")
        with open(out_dir / "proof1-verdicts.tsv", "w", encoding="utf-8", newline="\n") as fh:
            fh.write("test_id\tverdict\treason_group\n")
            for row in all_rows:
                fh.write("\t".join(row) + "\n")
        with open(out_dir / "proof1-nonconfirmed.tsv", "w", encoding="utf-8", newline="\n") as fh:
            fh.write("test_id\tverdict\treason_group\tdetail\n")
            for row in non_confirmed_rows:
                fh.write("\t".join(row) + "\n")

    return 0 if (counts["refuted"] == 0 and counts["cannot_evaluate"] == 0) else 2


def run_mutations(
    export_dir: pathlib.Path,
    sample_size: int,
    seed: int,
    out_file: pathlib.Path | None = None,
) -> int:
    t0 = time.perf_counter()
    all_tests = list(_iter_export_model_tests(export_dir))
    rng = random.Random(seed)

    # Stratified shuffle so both test types and both tiers are well represented
    cons_tests = [t for t in all_tests if t.test_type == "ConsistencyTest"]
    neg_tests = [t for t in all_tests if t.test_type == "NegativeEntailmentTest"]
    rng.shuffle(cons_tests)
    rng.shuffle(neg_tests)
    half = sample_size // 2
    candidates = cons_tests + neg_tests  # draw target half from each, topping up if skipped

    sampled_cons = 0
    sampled_neg = 0
    mutated_total = 0
    caught = 0
    missed: list[tuple[str, str, str]] = []
    skipped_no_single_fact = 0
    examples: list[dict[str, str]] = []
    example_kinds: set[str] = set()

    def process_pool(pool: list[ManifestTest], target: int) -> int:
        nonlocal mutated_total, caught, skipped_no_single_fact
        done = 0
        for mt in pool:
            if done >= target:
                break
            prem = parse_ofn_ontology(mt.premise_ofn)
            nconc = parse_ofn_ontology(mt.non_conclusion_ofn) if mt.non_conclusion_ofn else None
            model_text = (export_dir / mt.evidence_path).read_text(encoding="utf-8")
            base_res = evaluate_parsed(mt.test_type, prem, model_text, nconc)
            if base_res.verdict != "confirmed" or base_res.interpretation is None:
                continue
            model = parse_tff_model(model_text)
            prop = _propose_semantic_mutation(mt, prem, nconc, model_text, model, base_res.interpretation)
            if prop is None:
                skipped_no_single_fact += 1
                continue
            mut_text, mut_desc, rationale = prop
            mut_res = evaluate_parsed(mt.test_type, prem, mut_text, nconc)
            done += 1
            mutated_total += 1
            if mut_res.verdict != "confirmed":
                caught += 1
                # Collect 3 diverse examples (conclusion, object/class premise, data premise)
                kind = (
                    "conclusion"
                    if "conclusion" in rationale
                    else ("data" if ("dp_d" in mut_desc or "dt_" in mut_desc) else "premise_object")
                )
                if len(examples) < 3 and kind not in example_kinds:
                    example_kinds.add(kind)
                    examples.append(
                        {
                            "kind": kind,
                            "test_id": mt.test_id,
                            "test_type": mt.test_type,
                            "premise": "; ".join(format_ofn_node(ax) for ax in prem.axioms),
                            "conclusion": "; ".join(format_ofn_node(ax) for ax in nconc.axioms) if nconc else "(none)",
                            "mutation": mut_desc,
                            "rationale": rationale,
                            "verdict": mut_res.verdict,
                            "reason": mut_res.reason,
                        }
                    )
            else:
                missed.append((mt.test_id, mut_desc, rationale))
        return done

    sampled_cons = process_pool(cons_tests, half)
    sampled_neg = process_pool(neg_tests, sample_size - sampled_cons)
    elapsed = time.perf_counter() - t0

    lines = [
        f"Mutation check (seed={seed}, target={sample_size}):",
        f"  Sampled & mutated: {mutated_total} (ConsistencyTest={sampled_cons}, NegativeEntailmentTest={sampled_neg})",
        f"  Skipped (no single-fact semantic target matched): {skipped_no_single_fact}",
        f"  Mutations caught (rejected): {caught} / {mutated_total}",
        f"  Mutations missed:            {len(missed)}",
        f"  Elapsed:                     {elapsed:.2f}s",
        "",
        "Three concrete examples:",
    ]
    for i, ex in enumerate(examples, 1):
        lines.extend(
            [
                f"  Example {i} [{ex['kind']}] -- {ex['test_id']} ({ex['test_type']}):",
                f"    Premise axioms: {ex['premise']}",
                f"    Non-conclusion: {ex['conclusion']}",
                f"    Single-fact edit: {ex['mutation']}  ({ex['rationale']})",
                f"    Evaluator verdict: {ex['verdict']} ({ex['reason']})",
            ]
        )
    if missed:
        lines.append("")
        lines.append("Missed mutations (up to 10):")
        for tid, md, rat in missed[:10]:
            lines.append(f"  {tid}: {md} ({rat})")

    report = "\n".join(lines) + "\n"
    print(report, end="")
    if out_file is not None:
        out_file.parent.mkdir(parents=True, exist_ok=True)
        out_file.write_text(report, encoding="utf-8")
    return 0 if (mutated_total >= 500 and caught == mutated_total) else 2


def run_smallest(
    export_dir: pathlib.Path,
    count: int,
    out_file: pathlib.Path | None = None,
) -> int:
    items: list[tuple[tuple[int, int, int, str], ManifestTest, ParsedOntology]] = []
    prem_cache: dict[tuple[str, str], ParsedOntology] = {}
    for mt in _iter_export_model_tests(export_dir):
        okey = (mt.tier, mt.ontology_id)
        prem = prem_cache.get(okey)
        if prem is None:
            prem = parse_ofn_ontology(mt.premise_ofn)
            prem_cache[okey] = prem
        ax_text = " ".join(format_ofn_node(ax) for ax in prem.axioms)
        has_conc = 0 if mt.non_conclusion_ofn is None else 1
        key = (len(prem.axioms), len(ax_text), has_conc, mt.test_id)
        items.append((key, mt, prem))

    items.sort(key=lambda row: row[0])
    lines = [
        f"Ten smallest model-evidence tests (ordered by: logical axiom count, logical axiom text length, consistency-before-entailment, test id):",
        "",
    ]
    for rank, (_key, mt, prem) in enumerate(items[:count], 1):
        nconc = parse_ofn_ontology(mt.non_conclusion_ofn) if mt.non_conclusion_ofn else None
        model_text = (export_dir / mt.evidence_path).read_text(encoding="utf-8")
        res = evaluate_parsed(mt.test_type, prem, model_text, nconc)
        lines.append(f"### {rank}. {mt.test_id} ({mt.test_type}, tier={mt.tier}, ontology={mt.ontology_id}, class={mt.class_label})")
        lines.append(f"- Premise axioms ({len(prem.axioms)}): " + "; ".join(format_ofn_node(ax) for ax in prem.axioms))
        if nconc is not None:
            lines.append("- Non-conclusion: " + "; ".join(format_ofn_node(ax) for ax in nconc.axioms))
        else:
            lines.append("- Conclusion: (none -- consistency test)")
        if res.interpretation is not None:
            lines.append("- Model in OWL terms:")
            for ml in format_interpretation_owl(res.interpretation, prem).splitlines():
                lines.append(f"    {ml}")
        lines.append(f"- Verdict: {res.verdict} ({res.reason})")
        lines.append("")

    report = "\n".join(lines)
    print(report)
    if out_file is not None:
        out_file.parent.mkdir(parents=True, exist_ok=True)
        out_file.write_text(report, encoding="utf-8")
    return 0


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="OWL 2 Direct Semantics finite-model evaluator.")
    sub = parser.add_subparsers(dest="cmd", required=True)

    p_eval = sub.add_parser("evaluate", help="Evaluate all model-evidence tests in a release export.")
    p_eval.add_argument("--export", required=True, type=pathlib.Path)
    p_eval.add_argument("--out-dir", type=pathlib.Path, default=None)

    p_mut = sub.add_parser("mutate", help="Run single-fact mutation sanity checks (uses evaluator routines; not independent).")
    p_mut.add_argument("--export", required=True, type=pathlib.Path)
    p_mut.add_argument("--sample", type=int, default=600)
    p_mut.add_argument("--seed", type=int, default=20261211)
    p_mut.add_argument("--out", type=pathlib.Path, default=None)

    p_sm = sub.add_parser("smallest", help="Print the smallest model-evidence tests readably.")
    p_sm.add_argument("--export", required=True, type=pathlib.Path)
    p_sm.add_argument("--count", type=int, default=10)
    p_sm.add_argument("--out", type=pathlib.Path, default=None)

    args = parser.parse_args(argv)
    if args.cmd == "evaluate":
        return run_corpus(args.export, args.out_dir)
    if args.cmd == "mutate":
        return run_mutations(args.export, args.sample, args.seed, args.out)
    if args.cmd == "smallest":
        return run_smallest(args.export, args.count, args.out)
    return 1


if __name__ == "__main__":
    sys.exit(main())
