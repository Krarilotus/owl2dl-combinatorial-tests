#!/usr/bin/env python3
"""OWL 2 Functional-Style Syntax -> TPTP (FOF / TFF0) translator.

Implements OWL 2 Direct Semantics (W3C Rec 2012) for the fragment used by the
small-scope enumerator, minimal disagreement tier, and feature-triple coverage tier.

Pure object ontologies (no data properties, datatypes, or literals) are emitted
as unsorted TPTP FOF over the nonempty object domain.
Data-bearing ontologies are emitted as two-sorted TPTP TFF0 with disjoint
nonempty sorts `obj` (objects) and `dat` (data values), with an open-domain
axiomatization of the datatype map for `rdfs:Literal`, `xsd:integer`,
`xsd:string`, integer literals 0 and 1, and the facets `minInclusive`/`maxInclusive`.
"""

from __future__ import annotations

import re
import sys
from dataclasses import dataclass, field
from typing import Any, List, Optional, Sequence, Set, Tuple


class UnsupportedConstructError(Exception):
    """Raised when an OWL construct is outside the faithful fragment."""


# ---------------------------------------------------------------------------
# Lexer and recursive-descent parser for OWL 2 Functional-Style Syntax
# ---------------------------------------------------------------------------

TOKEN_RE = re.compile(
    r"""
    \s*(?:
        (?P<LPAREN>\()
      | (?P<RPAREN>\))
      | (?P<EQUALS>=)
      | (?P<IRI><[^>]*>)
      | (?P<LIT>"(?:\\.|[^"\\])*"(?:\^\^(?:<[^>]*>|[A-Za-z_][A-Za-z0-9_.-]*:[A-Za-z0-9_.-]*)|@[A-Za-z0-9-]+)?)
      | (?P<INT>[0-9]+)
      | (?P<QNAME>[A-Za-z0-9_.-]*:[A-Za-z0-9_.-]*)
      | (?P<WORD>[A-Za-z_][A-Za-z0-9_.-]*)
    )
    """,
    re.VERBOSE,
)


@dataclass(frozen=True)
class Token:
    kind: str
    value: str
    pos: int


def tokenize(text: str) -> List[Token]:
    tokens: List[Token] = []
    pos = 0
    n = len(text)
    while pos < n:
        if text[pos].isspace():
            pos += 1
            continue
        m = TOKEN_RE.match(text, pos)
        if not m:
            raise ValueError(f"Unexpected character at pos {pos}: {text[pos:pos+40]!r}")
        kind = m.lastgroup
        assert kind is not None
        tokens.append(Token(kind, m.group(kind), pos))
        pos = m.end()
    return tokens


@dataclass
class Node:
    """An S-expression-like node: head(args...) or a list-group (head=='__LIST__')."""
    head: str
    args: List[Any]  # Node or str (atom: IRI/QNAME/LIT/INT)


class Parser:
    def __init__(self, tokens: List[Token]):
        self.tokens = tokens
        self.i = 0

    def peek(self) -> Optional[Token]:
        return self.tokens[self.i] if self.i < len(self.tokens) else None

    def next(self) -> Token:
        tok = self.tokens[self.i]
        self.i += 1
        return tok

    def expect(self, kind: str) -> Token:
        tok = self.next()
        if tok.kind != kind:
            raise ValueError(f"Expected {kind}, got {tok}")
        return tok

    def parse_all(self) -> List[Node]:
        items: List[Node] = []
        while self.peek() is not None:
            item = self.parse_item()
            if not isinstance(item, Node):
                raise ValueError(f"Expected top-level form, got {item!r}")
            items.append(item)
        return items

    def parse_item(self) -> Any:
        tok = self.peek()
        assert tok is not None
        if tok.kind == "LPAREN":
            self.next()
            elems: List[Any] = []
            while self.peek() is not None and self.peek().kind != "RPAREN":
                elems.append(self.parse_item())
            self.expect("RPAREN")
            return Node("__LIST__", elems)
        if tok.kind == "WORD":
            self.next()
            if self.peek() is not None and self.peek().kind == "LPAREN":
                self.next()
                args: List[Any] = []
                while self.peek() is not None and self.peek().kind != "RPAREN":
                    # Handle Prefix(:=<iri>)
                    if tok.value == "Prefix":
                        p_tok = self.next()
                        if self.peek() is not None and self.peek().kind == "EQUALS":
                            self.next()
                            iri_tok = self.next()
                            args.append((p_tok.value, iri_tok.value))
                            continue
                        args.append(p_tok.value)
                        continue
                    args.append(self.parse_item())
                self.expect("RPAREN")
                return Node(tok.value, args)
            return tok.value
        # Atom: IRI, LIT, INT, QNAME
        self.next()
        return tok.value


def parse_owl_axioms(text: str) -> List[Node]:
    """Parse either a full Ontology(...) document or a bare sequence of axioms."""
    tokens = tokenize(text)
    forms = Parser(tokens).parse_all()
    axioms: List[Node] = []
    for form in forms:
        if form.head == "Prefix":
            continue
        elif form.head == "Ontology":
            # Skip optional ontology IRI (and version IRI) atoms at the start
            for arg in form.args:
                if isinstance(arg, Node):
                    axioms.append(arg)
        else:
            axioms.append(form)
    return axioms


# ---------------------------------------------------------------------------
# Symbol sanitization and literal parsing
# ---------------------------------------------------------------------------

def norm_entity(name: str) -> str:
    """Normalize full IRIs of standard prefixes into canonical prefixed names."""
    if name.startswith("<") and name.endswith(">"):
        iri = name[1:-1]
        prefixes = [
            ("http://example.org/scope#", ":"),
            ("http://www.w3.org/2002/07/owl#", "owl:"),
            ("http://www.w3.org/1999/02/22-rdf-syntax-ns#", "rdf:"),
            ("http://www.w3.org/2000/01/rdf-schema#", "rdfs:"),
            ("http://www.w3.org/2001/XMLSchema#", "xsd:"),
            ("http://purl.obolibrary.org/obo/", "obo:"),
        ]
        for base, pfx in prefixes:
            if iri.startswith(base):
                return pfx + iri[len(base):]
    return name


def sanitize_id(name: str) -> str:
    name = norm_entity(name)
    out = re.sub(r"[^A-Za-z0-9_]", "_", name)
    out = re.sub(r"_+", "_", out).strip("_")
    if not out:
        out = "empty"
    return out


def parse_literal(lit: str) -> Tuple[str, str]:
    """Return (lexical, normalized_datatype)."""
    if "^^" in lit:
        m = re.match(r'^"(.*)"\^\^(.+)$', lit)
        if not m:
            raise UnsupportedConstructError(f"Cannot parse typed literal: {lit}")
        return m.group(1), norm_entity(m.group(2))
    raise UnsupportedConstructError(f"Unsupported literal form: {lit}")


# ---------------------------------------------------------------------------
# Translator
# ---------------------------------------------------------------------------

QUESTIONS = [
    "consistency",
    "A_sat",
    "B_sat",
    "A_sub_B",
    "B_sub_A",
    "T_sub_A",
    "T_sub_B",
    "a_in_A",
    "a_in_B",
    "b_in_A",
    "b_in_B",
]


@dataclass
class OntologyInfo:
    axioms: List[Node]
    classes: Set[str] = field(default_factory=set)
    obj_props: Set[str] = field(default_factory=set)
    data_props: Set[str] = field(default_factory=set)
    individuals: Set[str] = field(default_factory=set)
    defined_datatypes: Set[str] = field(default_factory=set)
    uses_data: bool = False
    uses_haskey: bool = False
    max_data_card: int = 0


BUILTIN_CLASSES = {"owl:Thing", "owl:Nothing"}
BUILTIN_OP = {"owl:topObjectProperty", "owl:bottomObjectProperty"}
BUILTIN_DP = {"owl:topDataProperty", "owl:bottomDataProperty"}
BUILTIN_DT = {"rdfs:Literal", "xsd:integer", "xsd:string"}


def collect_info(axioms: List[Node], include_scope_query_vocab: bool = True) -> OntologyInfo:
    info = OntologyInfo(axioms=axioms)
    if include_scope_query_vocab:
        info.classes.update({":A", ":B"})
        info.individuals.update({":a", ":b"})

    def visit_op(expr: Any) -> None:
        if isinstance(expr, Node):
            if expr.head == "ObjectInverseOf":
                visit_op(expr.args[0])
            else:
                raise UnsupportedConstructError(f"Unknown object property expr: {expr}")
        else:
            e = norm_entity(expr)
            if e not in BUILTIN_OP:
                info.obj_props.add(e)

    def visit_dp(expr: Any) -> None:
        info.uses_data = True
        if isinstance(expr, Node):
            raise UnsupportedConstructError(f"Unknown data property expr: {expr}")
        e = norm_entity(expr)
        if e not in BUILTIN_DP:
            info.data_props.add(e)

    def visit_dr(expr: Any) -> None:
        info.uses_data = True
        if isinstance(expr, Node):
            h = expr.head
            if h in ("DataIntersectionOf", "DataUnionOf", "DataComplementOf"):
                for a in expr.args:
                    visit_dr(a)
            elif h == "DataOneOf":
                for lit in expr.args:
                    parse_literal(lit)
            elif h == "DatatypeRestriction":
                dt = norm_entity(expr.args[0])
                if dt not in BUILTIN_DT:
                    info.defined_datatypes.add(dt)
                # args[1:] are facet, literal pairs
                for idx in range(1, len(expr.args), 2):
                    parse_literal(expr.args[idx + 1])
            else:
                raise UnsupportedConstructError(f"Unknown data range: {expr}")
        else:
            dt = norm_entity(expr)
            if dt not in BUILTIN_DT:
                info.defined_datatypes.add(dt)

    def visit_ce(expr: Any) -> None:
        if isinstance(expr, Node):
            h = expr.head
            if h in ("ObjectIntersectionOf", "ObjectUnionOf", "ObjectComplementOf"):
                for a in expr.args:
                    visit_ce(a)
            elif h == "ObjectOneOf":
                for ind in expr.args:
                    info.individuals.add(norm_entity(ind))
            elif h in ("ObjectSomeValuesFrom", "ObjectAllValuesFrom"):
                visit_op(expr.args[0])
                visit_ce(expr.args[1])
            elif h == "ObjectHasValue":
                visit_op(expr.args[0])
                info.individuals.add(norm_entity(expr.args[1]))
            elif h == "ObjectHasSelf":
                visit_op(expr.args[0])
            elif h in ("ObjectMinCardinality", "ObjectMaxCardinality", "ObjectExactCardinality"):
                visit_op(expr.args[1])
                if len(expr.args) >= 3:
                    visit_ce(expr.args[2])
            elif h in ("DataSomeValuesFrom", "DataAllValuesFrom"):
                visit_dp(expr.args[0])
                visit_dr(expr.args[1])
            elif h == "DataHasValue":
                visit_dp(expr.args[0])
                parse_literal(expr.args[1])
            elif h in ("DataMinCardinality", "DataMaxCardinality", "DataExactCardinality"):
                n = int(expr.args[0])
                if n > info.max_data_card:
                    info.max_data_card = n
                visit_dp(expr.args[1])
                if len(expr.args) >= 3:
                    visit_dr(expr.args[2])
            else:
                raise UnsupportedConstructError(f"Unknown class expr: {expr}")
        else:
            c = norm_entity(expr)
            if c not in BUILTIN_CLASSES:
                info.classes.add(c)

    for ax in axioms:
        h = ax.head
        if h == "Declaration":
            inner = ax.args[0]
            assert isinstance(inner, Node)
            e = norm_entity(inner.args[0])
            if inner.head == "Class":
                if e not in BUILTIN_CLASSES:
                    info.classes.add(e)
            elif inner.head == "ObjectProperty":
                if e not in BUILTIN_OP:
                    info.obj_props.add(e)
            elif inner.head == "DataProperty":
                # Declaration alone does not force data axioms unless actually used
                pass
            elif inner.head == "Datatype":
                pass
            elif inner.head == "NamedIndividual":
                info.individuals.add(e)
            elif inner.head == "AnnotationProperty":
                pass
            else:
                raise UnsupportedConstructError(f"Unknown Declaration: {ax}")
        elif h in ("SubClassOf", "EquivalentClasses", "DisjointClasses"):
            for a in ax.args:
                visit_ce(a)
        elif h == "DisjointUnion":
            c = norm_entity(ax.args[0])
            if c not in BUILTIN_CLASSES:
                info.classes.add(c)
            for a in ax.args[1:]:
                visit_ce(a)
        elif h == "SubObjectPropertyOf":
            lhs = ax.args[0]
            if isinstance(lhs, Node) and lhs.head == "ObjectPropertyChain":
                for p in lhs.args:
                    visit_op(p)
            else:
                visit_op(lhs)
            visit_op(ax.args[1])
        elif h in ("EquivalentObjectProperties", "DisjointObjectProperties", "InverseObjectProperties"):
            for p in ax.args:
                visit_op(p)
        elif h in ("ObjectPropertyDomain", "ObjectPropertyRange"):
            visit_op(ax.args[0])
            visit_ce(ax.args[1])
        elif h in (
            "FunctionalObjectProperty",
            "InverseFunctionalObjectProperty",
            "ReflexiveObjectProperty",
            "IrreflexiveObjectProperty",
            "SymmetricObjectProperty",
            "AsymmetricObjectProperty",
            "TransitiveObjectProperty",
        ):
            visit_op(ax.args[0])
        elif h in ("SubDataPropertyOf", "EquivalentDataProperties", "DisjointDataProperties", "FunctionalDataProperty"):
            for p in ax.args:
                visit_dp(p)
        elif h == "DataPropertyDomain":
            visit_dp(ax.args[0])
            visit_ce(ax.args[1])
        elif h == "DataPropertyRange":
            visit_dp(ax.args[0])
            visit_dr(ax.args[1])
        elif h == "DatatypeDefinition":
            info.uses_data = True
            dt = norm_entity(ax.args[0])
            if dt not in BUILTIN_DT:
                info.defined_datatypes.add(dt)
            visit_dr(ax.args[1])
        elif h == "HasKey":
            info.uses_haskey = True
            visit_ce(ax.args[0])
            ops_node = ax.args[1]
            dps_node = ax.args[2]
            assert isinstance(ops_node, Node) and ops_node.head == "__LIST__"
            assert isinstance(dps_node, Node) and dps_node.head == "__LIST__"
            for p in ops_node.args:
                visit_op(p)
            for p in dps_node.args:
                visit_dp(p)
        elif h == "ClassAssertion":
            visit_ce(ax.args[0])
            info.individuals.add(norm_entity(ax.args[1]))
        elif h in ("ObjectPropertyAssertion", "NegativeObjectPropertyAssertion"):
            visit_op(ax.args[0])
            info.individuals.add(norm_entity(ax.args[1]))
            info.individuals.add(norm_entity(ax.args[2]))
        elif h in ("DataPropertyAssertion", "NegativeDataPropertyAssertion"):
            visit_dp(ax.args[0])
            info.individuals.add(norm_entity(ax.args[1]))
            parse_literal(ax.args[2])
        elif h in ("SameIndividual", "DifferentIndividuals"):
            for ind in ax.args:
                info.individuals.add(norm_entity(ind))
        else:
            raise UnsupportedConstructError(f"Unsupported axiom: {ax}")

    return info


class TptpEmitter:
    def __init__(self, info: OntologyInfo):
        self.info = info
        self.typed = info.uses_data  # TFF0 if data constructs appear, else FOF
        self.var_counter = 0

    def fresh_obj(self, prefix: str = "X") -> str:
        self.var_counter += 1
        return f"{prefix}{self.var_counter}"

    def fresh_dat(self, prefix: str = "V") -> str:
        self.var_counter += 1
        return f"{prefix}{self.var_counter}"

    def q_obj(self, var: str) -> str:
        return f"{var} : obj" if self.typed else var

    def q_dat(self, var: str) -> str:
        assert self.typed
        return f"{var} : dat"

    def sym_class(self, c: str) -> str:
        return "c_" + sanitize_id(c)

    def sym_op(self, p: str) -> str:
        return "p_" + sanitize_id(p)

    def sym_dp(self, p: str) -> str:
        return "dp_" + sanitize_id(p)

    def sym_ind(self, a: str) -> str:
        return "i_" + sanitize_id(a)

    def sym_dt(self, dt: str) -> str:
        return "dt_def_" + sanitize_id(dt)

    def trans_lit(self, lit: str) -> str:
        lex, dt = parse_literal(lit)
        if dt == "xsd:integer":
            try:
                val = int(lex)
            except ValueError as exc:
                raise UnsupportedConstructError(f"Non-integer xsd:integer literal: {lit}") from exc
            if val == 0:
                return "lit_int_0"
            if val == 1:
                return "lit_int_1"
            raise UnsupportedConstructError(f"Integer literal outside {{0,1}}: {lit}")
        raise UnsupportedConstructError(f"Unsupported literal: {lit}")

    def trans_op(self, expr: Any, x: str, y: str) -> str:
        if isinstance(expr, Node):
            if expr.head == "ObjectInverseOf":
                return self.trans_op(expr.args[0], y, x)
            raise UnsupportedConstructError(f"Unknown OP: {expr}")
        e = norm_entity(expr)
        if e == "owl:topObjectProperty":
            return "$true"
        if e == "owl:bottomObjectProperty":
            return "$false"
        return f"{self.sym_op(e)}({x}, {y})"

    def trans_dp(self, expr: Any, x: str, v: str) -> str:
        e = norm_entity(expr)
        if e == "owl:topDataProperty":
            return "$true"
        if e == "owl:bottomDataProperty":
            return "$false"
        return f"{self.sym_dp(e)}({x}, {v})"

    def trans_dr(self, expr: Any, v: str) -> str:
        if isinstance(expr, Node):
            h = expr.head
            if h == "DataIntersectionOf":
                parts = [self.trans_dr(a, v) for a in expr.args]
                return "(" + " & ".join(parts) + ")"
            if h == "DataUnionOf":
                parts = [self.trans_dr(a, v) for a in expr.args]
                return "(" + " | ".join(parts) + ")"
            if h == "DataComplementOf":
                return f"(~({self.trans_dr(expr.args[0], v)}))"
            if h == "DataOneOf":
                parts = [f"({v} = {self.trans_lit(lit)})" for lit in expr.args]
                return "(" + " | ".join(parts) + ")"
            if h == "DatatypeRestriction":
                dt = norm_entity(expr.args[0])
                if dt != "xsd:integer":
                    raise UnsupportedConstructError(f"Facet restriction on non-integer datatype: {expr}")
                conds = [f"dt_integer({v})"]
                for idx in range(1, len(expr.args), 2):
                    facet = norm_entity(expr.args[idx])
                    lex, ldt = parse_literal(expr.args[idx + 1])
                    if ldt != "xsd:integer":
                        raise UnsupportedConstructError(f"Non-integer facet value: {expr}")
                    val = int(lex)
                    if facet == "xsd:minInclusive" and val == 1:
                        conds.append(f"dt_int_ge1({v})")
                    elif facet == "xsd:maxInclusive" and val == 0:
                        conds.append(f"dt_int_le0({v})")
                    elif facet == "xsd:minInclusive" and val == 0:
                        conds.append(f"({v} = lit_int_0 | dt_int_ge1({v}))")
                    elif facet == "xsd:maxInclusive" and val == 1:
                        conds.append(f"(dt_int_le0({v}) | {v} = lit_int_1)")
                    else:
                        raise UnsupportedConstructError(f"Unsupported facet {facet} {val} in {expr}")
                return "(" + " & ".join(conds) + ")"
            raise UnsupportedConstructError(f"Unknown DR: {expr}")
        dt = norm_entity(expr)
        if dt == "rdfs:Literal":
            return "$true"
        if dt == "xsd:integer":
            return f"dt_integer({v})"
        if dt == "xsd:string":
            return f"dt_string({v})"
        return f"{self.sym_dt(dt)}({v})"

    def trans_obj_min(self, n: int, op: Any, ce: Any, x: str) -> str:
        if n == 0:
            return "$true"
        ys = [self.fresh_obj("Y") for _ in range(n)]
        qvars = ", ".join(self.q_obj(y) for y in ys)
        conjs = []
        for y in ys:
            conjs.append(self.trans_op(op, x, y))
            conjs.append(self.trans_ce(ce, y))
        for i in range(n):
            for j in range(i + 1, n):
                conjs.append(f"({ys[i]} != {ys[j]})")
        return f"(?[{qvars}] : (" + " & ".join(conjs) + "))"

    def trans_obj_max(self, n: int, op: Any, ce: Any, x: str) -> str:
        ys = [self.fresh_obj("Y") for _ in range(n + 1)]
        qvars = ", ".join(self.q_obj(y) for y in ys)
        ants = []
        for y in ys:
            ants.append(self.trans_op(op, x, y))
            ants.append(self.trans_ce(ce, y))
        ant_s = " & ".join(ants)
        if n == 0:
            return f"(![{qvars}] : ~({ant_s}))"
        eqs = []
        for i in range(n + 1):
            for j in range(i + 1, n + 1):
                eqs.append(f"({ys[i]} = {ys[j]})")
        eq_s = " | ".join(eqs)
        return f"(![{qvars}] : (({ant_s}) => ({eq_s})))"

    def trans_data_min(self, n: int, dp: Any, dr: Any, x: str) -> str:
        if n == 0:
            return "$true"
        vs = [self.fresh_dat("V") for _ in range(n)]
        qvars = ", ".join(self.q_dat(v) for v in vs)
        conjs = []
        for v in vs:
            conjs.append(self.trans_dp(dp, x, v))
            conjs.append(self.trans_dr(dr, v))
        for i in range(n):
            for j in range(i + 1, n):
                conjs.append(f"({vs[i]} != {vs[j]})")
        return f"(?[{qvars}] : (" + " & ".join(conjs) + "))"

    def trans_data_max(self, n: int, dp: Any, dr: Any, x: str) -> str:
        vs = [self.fresh_dat("V") for _ in range(n + 1)]
        qvars = ", ".join(self.q_dat(v) for v in vs)
        ants = []
        for v in vs:
            ants.append(self.trans_dp(dp, x, v))
            ants.append(self.trans_dr(dr, v))
        ant_s = " & ".join(ants)
        if n == 0:
            return f"(![{qvars}] : ~({ant_s}))"
        eqs = []
        for i in range(n + 1):
            for j in range(i + 1, n + 1):
                eqs.append(f"({vs[i]} = {vs[j]})")
        eq_s = " | ".join(eqs)
        return f"(![{qvars}] : (({ant_s}) => ({eq_s})))"

    def trans_ce(self, expr: Any, x: str) -> str:
        if isinstance(expr, Node):
            h = expr.head
            if h == "ObjectIntersectionOf":
                return "(" + " & ".join(self.trans_ce(a, x) for a in expr.args) + ")"
            if h == "ObjectUnionOf":
                return "(" + " | ".join(self.trans_ce(a, x) for a in expr.args) + ")"
            if h == "ObjectComplementOf":
                return f"(~({self.trans_ce(expr.args[0], x)}))"
            if h == "ObjectOneOf":
                parts = [f"({x} = {self.sym_ind(a)})" for a in expr.args]
                return "(" + " | ".join(parts) + ")"
            if h == "ObjectSomeValuesFrom":
                y = self.fresh_obj("Y")
                return f"(?[{self.q_obj(y)}] : ({self.trans_op(expr.args[0], x, y)} & {self.trans_ce(expr.args[1], y)}))"
            if h == "ObjectAllValuesFrom":
                y = self.fresh_obj("Y")
                return f"(![{self.q_obj(y)}] : ({self.trans_op(expr.args[0], x, y)} => {self.trans_ce(expr.args[1], y)}))"
            if h == "ObjectHasValue":
                return self.trans_op(expr.args[0], x, self.sym_ind(expr.args[1]))
            if h == "ObjectHasSelf":
                return self.trans_op(expr.args[0], x, x)
            if h == "ObjectMinCardinality":
                n = int(expr.args[0])
                ce = expr.args[2] if len(expr.args) >= 3 else "owl:Thing"
                return self.trans_obj_min(n, expr.args[1], ce, x)
            if h == "ObjectMaxCardinality":
                n = int(expr.args[0])
                ce = expr.args[2] if len(expr.args) >= 3 else "owl:Thing"
                return self.trans_obj_max(n, expr.args[1], ce, x)
            if h == "ObjectExactCardinality":
                n = int(expr.args[0])
                ce = expr.args[2] if len(expr.args) >= 3 else "owl:Thing"
                return f"({self.trans_obj_min(n, expr.args[1], ce, x)} & {self.trans_obj_max(n, expr.args[1], ce, x)})"
            if h == "DataSomeValuesFrom":
                v = self.fresh_dat("V")
                return f"(?[{self.q_dat(v)}] : ({self.trans_dp(expr.args[0], x, v)} & {self.trans_dr(expr.args[1], v)}))"
            if h == "DataAllValuesFrom":
                v = self.fresh_dat("V")
                return f"(![{self.q_dat(v)}] : ({self.trans_dp(expr.args[0], x, v)} => {self.trans_dr(expr.args[1], v)}))"
            if h == "DataHasValue":
                return self.trans_dp(expr.args[0], x, self.trans_lit(expr.args[1]))
            if h == "DataMinCardinality":
                n = int(expr.args[0])
                dr = expr.args[2] if len(expr.args) >= 3 else "rdfs:Literal"
                return self.trans_data_min(n, expr.args[1], dr, x)
            if h == "DataMaxCardinality":
                n = int(expr.args[0])
                dr = expr.args[2] if len(expr.args) >= 3 else "rdfs:Literal"
                return self.trans_data_max(n, expr.args[1], dr, x)
            if h == "DataExactCardinality":
                n = int(expr.args[0])
                dr = expr.args[2] if len(expr.args) >= 3 else "rdfs:Literal"
                return f"({self.trans_data_min(n, expr.args[1], dr, x)} & {self.trans_data_max(n, expr.args[1], dr, x)})"
            raise UnsupportedConstructError(f"Unknown CE: {expr}")
        c = norm_entity(expr)
        if c == "owl:Thing":
            return "$true"
        if c == "owl:Nothing":
            return "$false"
        return f"{self.sym_class(c)}({x})"

    def trans_axiom(self, ax: Node) -> List[str]:
        h = ax.head
        if h == "Declaration":
            return []
        if h == "SubClassOf":
            x = self.fresh_obj("X")
            return [f"(![{self.q_obj(x)}] : ({self.trans_ce(ax.args[0], x)} => {self.trans_ce(ax.args[1], x)}))"]
        if h == "EquivalentClasses":
            out = []
            for i in range(len(ax.args) - 1):
                x = self.fresh_obj("X")
                out.append(f"(![{self.q_obj(x)}] : ({self.trans_ce(ax.args[i], x)} <=> {self.trans_ce(ax.args[i+1], x)}))")
            return out
        if h == "DisjointClasses":
            out = []
            for i in range(len(ax.args)):
                for j in range(i + 1, len(ax.args)):
                    x = self.fresh_obj("X")
                    out.append(f"(![{self.q_obj(x)}] : ~({self.trans_ce(ax.args[i], x)} & {self.trans_ce(ax.args[j], x)}))")
            return out
        if h == "DisjointUnion":
            lhs = ax.args[0]
            rhs = ax.args[1:]
            x = self.fresh_obj("X")
            union_s = " | ".join(self.trans_ce(c, x) for c in rhs)
            out = [f"(![{self.q_obj(x)}] : ({self.trans_ce(lhs, x)} <=> ({union_s})))"]
            for i in range(len(rhs)):
                for j in range(i + 1, len(rhs)):
                    x2 = self.fresh_obj("X")
                    out.append(f"(![{self.q_obj(x2)}] : ~({self.trans_ce(rhs[i], x2)} & {self.trans_ce(rhs[j], x2)}))")
            return out
        if h == "SubObjectPropertyOf":
            lhs = ax.args[0]
            rhs = ax.args[1]
            if isinstance(lhs, Node) and lhs.head == "ObjectPropertyChain":
                chain = lhs.args
                xs = [self.fresh_obj("X") for _ in range(len(chain) + 1)]
                qvars = ", ".join(self.q_obj(v) for v in xs)
                steps = " & ".join(self.trans_op(chain[k], xs[k], xs[k + 1]) for k in range(len(chain)))
                return [f"(![{qvars}] : (({steps}) => {self.trans_op(rhs, xs[0], xs[-1])}))"]
            x, y = self.fresh_obj("X"), self.fresh_obj("Y")
            return [f"(![{self.q_obj(x)}, {self.q_obj(y)}] : ({self.trans_op(lhs, x, y)} => {self.trans_op(rhs, x, y)}))"]
        if h == "EquivalentObjectProperties":
            out = []
            for i in range(len(ax.args) - 1):
                x, y = self.fresh_obj("X"), self.fresh_obj("Y")
                out.append(f"(![{self.q_obj(x)}, {self.q_obj(y)}] : ({self.trans_op(ax.args[i], x, y)} <=> {self.trans_op(ax.args[i+1], x, y)}))")
            return out
        if h == "DisjointObjectProperties":
            out = []
            for i in range(len(ax.args)):
                for j in range(i + 1, len(ax.args)):
                    x, y = self.fresh_obj("X"), self.fresh_obj("Y")
                    out.append(f"(![{self.q_obj(x)}, {self.q_obj(y)}] : ~({self.trans_op(ax.args[i], x, y)} & {self.trans_op(ax.args[j], x, y)}))")
            return out
        if h == "InverseObjectProperties":
            x, y = self.fresh_obj("X"), self.fresh_obj("Y")
            return [f"(![{self.q_obj(x)}, {self.q_obj(y)}] : ({self.trans_op(ax.args[0], x, y)} <=> {self.trans_op(ax.args[1], y, x)}))"]
        if h == "ObjectPropertyDomain":
            x, y = self.fresh_obj("X"), self.fresh_obj("Y")
            return [f"(![{self.q_obj(x)}, {self.q_obj(y)}] : ({self.trans_op(ax.args[0], x, y)} => {self.trans_ce(ax.args[1], x)}))"]
        if h == "ObjectPropertyRange":
            x, y = self.fresh_obj("X"), self.fresh_obj("Y")
            return [f"(![{self.q_obj(x)}, {self.q_obj(y)}] : ({self.trans_op(ax.args[0], x, y)} => {self.trans_ce(ax.args[1], y)}))"]
        if h == "FunctionalObjectProperty":
            x, y1, y2 = self.fresh_obj("X"), self.fresh_obj("Y"), self.fresh_obj("Y")
            return [f"(![{self.q_obj(x)}, {self.q_obj(y1)}, {self.q_obj(y2)}] : (({self.trans_op(ax.args[0], x, y1)} & {self.trans_op(ax.args[0], x, y2)}) => ({y1} = {y2})))"]
        if h == "InverseFunctionalObjectProperty":
            x1, x2, y = self.fresh_obj("X"), self.fresh_obj("X"), self.fresh_obj("Y")
            return [f"(![{self.q_obj(x1)}, {self.q_obj(x2)}, {self.q_obj(y)}] : (({self.trans_op(ax.args[0], x1, y)} & {self.trans_op(ax.args[0], x2, y)}) => ({x1} = {x2})))"]
        if h == "ReflexiveObjectProperty":
            x = self.fresh_obj("X")
            return [f"(![{self.q_obj(x)}] : {self.trans_op(ax.args[0], x, x)})"]
        if h == "IrreflexiveObjectProperty":
            x = self.fresh_obj("X")
            return [f"(![{self.q_obj(x)}] : ~({self.trans_op(ax.args[0], x, x)}))"]
        if h == "SymmetricObjectProperty":
            x, y = self.fresh_obj("X"), self.fresh_obj("Y")
            return [f"(![{self.q_obj(x)}, {self.q_obj(y)}] : ({self.trans_op(ax.args[0], x, y)} => {self.trans_op(ax.args[0], y, x)}))"]
        if h == "AsymmetricObjectProperty":
            x, y = self.fresh_obj("X"), self.fresh_obj("Y")
            return [f"(![{self.q_obj(x)}, {self.q_obj(y)}] : ({self.trans_op(ax.args[0], x, y)} => ~({self.trans_op(ax.args[0], y, x)})))"]
        if h == "TransitiveObjectProperty":
            x, y, z = self.fresh_obj("X"), self.fresh_obj("Y"), self.fresh_obj("Z")
            return [f"(![{self.q_obj(x)}, {self.q_obj(y)}, {self.q_obj(z)}] : (({self.trans_op(ax.args[0], x, y)} & {self.trans_op(ax.args[0], y, z)}) => {self.trans_op(ax.args[0], x, z)}))"]
        if h == "SubDataPropertyOf":
            x, v = self.fresh_obj("X"), self.fresh_dat("V")
            return [f"(![{self.q_obj(x)}, {self.q_dat(v)}] : ({self.trans_dp(ax.args[0], x, v)} => {self.trans_dp(ax.args[1], x, v)}))"]
        if h == "EquivalentDataProperties":
            out = []
            for i in range(len(ax.args) - 1):
                x, v = self.fresh_obj("X"), self.fresh_dat("V")
                out.append(f"(![{self.q_obj(x)}, {self.q_dat(v)}] : ({self.trans_dp(ax.args[i], x, v)} <=> {self.trans_dp(ax.args[i+1], x, v)}))")
            return out
        if h == "DisjointDataProperties":
            out = []
            for i in range(len(ax.args)):
                for j in range(i + 1, len(ax.args)):
                    x, v = self.fresh_obj("X"), self.fresh_dat("V")
                    out.append(f"(![{self.q_obj(x)}, {self.q_dat(v)}] : ~({self.trans_dp(ax.args[i], x, v)} & {self.trans_dp(ax.args[j], x, v)}))")
            return out
        if h == "DataPropertyDomain":
            x, v = self.fresh_obj("X"), self.fresh_dat("V")
            return [f"(![{self.q_obj(x)}, {self.q_dat(v)}] : ({self.trans_dp(ax.args[0], x, v)} => {self.trans_ce(ax.args[1], x)}))"]
        if h == "DataPropertyRange":
            x, v = self.fresh_obj("X"), self.fresh_dat("V")
            return [f"(![{self.q_obj(x)}, {self.q_dat(v)}] : ({self.trans_dp(ax.args[0], x, v)} => {self.trans_dr(ax.args[1], v)}))"]
        if h == "FunctionalDataProperty":
            x, v1, v2 = self.fresh_obj("X"), self.fresh_dat("V"), self.fresh_dat("V")
            return [f"(![{self.q_obj(x)}, {self.q_dat(v1)}, {self.q_dat(v2)}] : (({self.trans_dp(ax.args[0], x, v1)} & {self.trans_dp(ax.args[0], x, v2)}) => ({v1} = {v2})))"]
        if h == "DatatypeDefinition":
            v = self.fresh_dat("V")
            dt = norm_entity(ax.args[0])
            return [f"(![{self.q_dat(v)}] : ({self.sym_dt(dt)}({v}) <=> {self.trans_dr(ax.args[1], v)}))"]
        if h == "HasKey":
            ce = ax.args[0]
            ops = ax.args[1].args
            dps = ax.args[2].args
            x, y = self.fresh_obj("X"), self.fresh_obj("Y")
            qvars = [self.q_obj(x), self.q_obj(y)]
            ants = [
                f"named({x})",
                f"named({y})",
                self.trans_ce(ce, x),
                self.trans_ce(ce, y),
            ]
            for p in ops:
                z = self.fresh_obj("Z")
                qvars.append(self.q_obj(z))
                ants.append(f"named({z})")
                ants.append(self.trans_op(p, x, z))
                ants.append(self.trans_op(p, y, z))
            for dp in dps:
                w = self.fresh_dat("W")
                qvars.append(self.q_dat(w))
                ants.append(self.trans_dp(dp, x, w))
                ants.append(self.trans_dp(dp, y, w))
            return [f"(![{', '.join(qvars)}] : ((" + " & ".join(ants) + f") => ({x} = {y})))"]
        if h == "ClassAssertion":
            return [self.trans_ce(ax.args[0], self.sym_ind(ax.args[1]))]
        if h == "ObjectPropertyAssertion":
            return [self.trans_op(ax.args[0], self.sym_ind(ax.args[1]), self.sym_ind(ax.args[2]))]
        if h == "NegativeObjectPropertyAssertion":
            return [f"~({self.trans_op(ax.args[0], self.sym_ind(ax.args[1]), self.sym_ind(ax.args[2]))})"]
        if h == "DataPropertyAssertion":
            return [self.trans_dp(ax.args[0], self.sym_ind(ax.args[1]), self.trans_lit(ax.args[2]))]
        if h == "NegativeDataPropertyAssertion":
            return [f"~({self.trans_dp(ax.args[0], self.sym_ind(ax.args[1]), self.trans_lit(ax.args[2]))})"]
        if h == "SameIndividual":
            out = []
            for i in range(len(ax.args) - 1):
                out.append(f"({self.sym_ind(ax.args[i])} = {self.sym_ind(ax.args[i+1])})")
            return out
        if h == "DifferentIndividuals":
            out = []
            for i in range(len(ax.args)):
                for j in range(i + 1, len(ax.args)):
                    out.append(f"({self.sym_ind(ax.args[i])} != {self.sym_ind(ax.args[j])})")
            return out
        raise UnsupportedConstructError(f"Unsupported axiom: {ax}")

    def emit_problem(self, question: str) -> str:
        lines: List[str] = []
        lang = "tff" if self.typed else "fof"
        lines.append(f"% Question: {question}")
        lines.append(f"% Format: {lang}")

        # 1. Type declarations (TFF only)
        if self.typed:
            lines.append("tff(sort_obj, type, obj : $tType).")
            lines.append("tff(sort_dat, type, dat : $tType).")
            if self.info.uses_haskey:
                lines.append("tff(t_named, type, named : obj > $o).")
            for c in sorted(self.info.classes):
                lines.append(f"tff(t_{self.sym_class(c)}, type, {self.sym_class(c)} : obj > $o).")
            for p in sorted(self.info.obj_props):
                lines.append(f"tff(t_{self.sym_op(p)}, type, {self.sym_op(p)} : (obj * obj) > $o).")
            for dp in sorted(self.info.data_props):
                lines.append(f"tff(t_{self.sym_dp(dp)}, type, {self.sym_dp(dp)} : (obj * dat) > $o).")
            for ind in sorted(self.info.individuals):
                lines.append(f"tff(t_{self.sym_ind(ind)}, type, {self.sym_ind(ind)} : obj).")
            for dt in sorted(self.info.defined_datatypes):
                lines.append(f"tff(t_{self.sym_dt(dt)}, type, {self.sym_dt(dt)} : dat > $o).")
            # Builtin datatype predicates and witness constants
            for pred in ("dt_integer", "dt_string", "dt_int_le0", "dt_int_ge1"):
                lines.append(f"tff(t_{pred}, type, {pred} : dat > $o).")
            k = max(3, self.info.max_data_card + 1)
            neg_consts = ["lit_int_0"] + [f"d_neg_{j}" for j in range(1, k + 1)]
            pos_consts = ["lit_int_1"] + [f"d_pos_{j}" for j in range(2, k + 2)]
            str_consts = [f"d_str_{j}" for j in range(1, k + 1)]
            oth_consts = [f"d_oth_{j}" for j in range(1, k + 1)]
            for cname in neg_consts + pos_consts + str_consts + oth_consts:
                lines.append(f"tff(t_{cname}, type, {cname} : dat).")

            # Datatype map axioms (open domain, >= k witnesses per infinite atom)
            lines.append("tff(dt_int_part, axiom, ![V : dat] : (dt_integer(V) <=> (dt_int_le0(V) | dt_int_ge1(V)))).")
            lines.append("tff(dt_int_disj, axiom, ![V : dat] : ~(dt_int_le0(V) & dt_int_ge1(V))).")
            lines.append("tff(dt_int_str_disj, axiom, ![V : dat] : ~(dt_integer(V) & dt_string(V))).")
            for c in neg_consts:
                lines.append(f"tff(dt_mem_{c}, axiom, dt_int_le0({c})).")
            for c in pos_consts:
                lines.append(f"tff(dt_mem_{c}, axiom, dt_int_ge1({c})).")
            for c in str_consts:
                lines.append(f"tff(dt_mem_{c}, axiom, dt_string({c})).")
            for c in oth_consts:
                lines.append(f"tff(dt_mem_{c}, axiom, (~dt_integer({c}) & ~dt_string({c}))).")
            for grp_name, grp in (("neg", neg_consts), ("pos", pos_consts), ("str", str_consts), ("oth", oth_consts)):
                for i in range(len(grp)):
                    for j in range(i + 1, len(grp)):
                        lines.append(f"tff(dt_neq_{grp_name}_{i}_{j}, axiom, ({grp[i]} != {grp[j]})).")

        # 2. Named predicate definition (when HasKey is present)
        if self.info.uses_haskey:
            inds = sorted(self.info.individuals)
            disj = " | ".join(f"(X = {self.sym_ind(a)})" for a in inds)
            lines.append(f"{lang}(named_def, axiom, ![{self.q_obj('X')}] : (named(X) <=> ({disj}))).")

        # 3. Ontology axioms
        ax_idx = 0
        for ax in self.info.axioms:
            for fml in self.trans_axiom(ax):
                ax_idx += 1
                lines.append(f"{lang}(ax_{ax_idx}, axiom, {fml}).")

        # 4. Query formula (satisfiability problem: UNSAT iff negated claim holds)
        q_fml = self.question_formula(question)
        if q_fml is not None:
            lines.append(f"{lang}(query, axiom, {q_fml}).")

        return "\n".join(lines) + "\n"

    def question_formula(self, question: str) -> Optional[str]:
        ca = self.sym_class(":A")
        cb = self.sym_class(":B")
        ia = self.sym_ind(":a")
        ib = self.sym_ind(":b")
        qx = self.q_obj("XQ")
        if question == "consistency":
            return None
        if question == "A_sat":
            return f"(?[{qx}] : {ca}(XQ))"
        if question == "B_sat":
            return f"(?[{qx}] : {cb}(XQ))"
        if question == "A_sub_B":
            return f"(?[{qx}] : ({ca}(XQ) & ~{cb}(XQ)))"
        if question == "B_sub_A":
            return f"(?[{qx}] : ({cb}(XQ) & ~{ca}(XQ)))"
        if question == "T_sub_A":
            return f"(?[{qx}] : ~{ca}(XQ))"
        if question == "T_sub_B":
            return f"(?[{qx}] : ~{cb}(XQ))"
        if question == "a_in_A":
            return f"(~{ca}({ia}))"
        if question == "a_in_B":
            return f"(~{cb}({ia}))"
        if question == "b_in_A":
            return f"(~{ca}({ib}))"
        if question == "b_in_B":
            return f"(~{cb}({ib}))"
        raise ValueError(f"Unknown question: {question}")


def translate(owl_text: str, question: str = "consistency") -> Tuple[str, str]:
    """Return (tptp_text, format_tag 'fof'|'tff')."""
    axioms = parse_owl_axioms(owl_text)
    info = collect_info(axioms, include_scope_query_vocab=True)
    emitter = TptpEmitter(info)
    return emitter.emit_problem(question), ("tff" if emitter.typed else "fof")


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: owl_to_tptp.py <owl_file> [question]", file=sys.stderr)
        sys.exit(2)
    with open(sys.argv[1], encoding="utf-8") as f:
        text = f.read()
    q = sys.argv[2] if len(sys.argv) >= 3 else "consistency"
    out, _ = translate(text, q)
    sys.stdout.write(out)
