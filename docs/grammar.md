# The grammar of the suite

Every ontology of the suite is built from one small grammar. This page states that grammar in full: the
vocabulary, every form with its size, the limits on operands, the size bound of the complete tier, the global
restrictions of OWL 2 DL as the enumerator checks them, the 67 features of the coverage tier, and the 32 renamings
by which the complete tier keeps one representative of each set of ontologies that the renamings map onto each
other.

The definition is the enumerator's source, `src/enumerator/src/scope.rs` (unchanged since v1.0.0; the dataset
record has the same file as `code/enumerator/src/scope.rs` in `code.tar.gz`). The forms are built in
`Tables::build_ranges`, `Tables::build_classes` and `Tables::build_axioms`, the global restrictions are checked in
`within_dl`, and the renamings are `symmetries`. Where this page and the source differ, the source is right.

OWL 2 documents are cited by section: the Structural Specification and Functional-Style Syntax ("SS") and the
Direct Semantics ("DS"), both W3C Recommendations, Second Edition, 11 December 2012.

## 1. Vocabulary and declarations

| Kind | Names | Written below as |
|---|---|---|
| Classes | `:A`, `:B`, `owl:Thing`, `owl:Nothing` | `A`, `B`, `⊤`, `⊥` |
| Object properties | `:r`, `:s`, their inverses, `owl:topObjectProperty`, `owl:bottomObjectProperty` | `r`, `s`, `r⁻`, `s⁻`, `U`, `⊥R` |
| Data properties | `:d`, `owl:topDataProperty`, `owl:bottomDataProperty` | `d`, `⊤D`, `⊥D` |
| Individuals | `:a`, `:b` | `a`, `b` |
| Datatypes | `rdfs:Literal`, `xsd:integer`, `xsd:string`, one defined datatype `:dt` | |
| Literals | `"0"^^xsd:integer`, `"1"^^xsd:integer` | `0`, `1` |
| Facets | `xsd:minInclusive "1"`, `xsd:maxInclusive "0"`, on `xsd:integer` only | `xsd:integer[≥ 1]`, `xsd:integer[≤ 0]` |
| Numbers in cardinality restrictions | 0, 1, 2 | `n` |

The prefix `:` is `http://example.org/scope#`. Every ontology declares `A`, `B`, `r`, `s`, `d`, `a` and `b`, and
also `:dt` when it contains a datatype definition. Both individuals are therefore named in every ontology, whether
or not an axiom mentions them; this matters for keys (`translation.md`, section 5). Declarations are not axioms of
the grammar: they have no size and are not counted when an ontology is said to have one, two or three axioms.

Below, `R` stands for any of the six object property expressions `r`, `r⁻`, `s`, `s⁻`, `U`, `⊥R`; `S` for one of
the four `r`, `r⁻`, `s`, `s⁻`; `p` for `d` or `⊥D`; `x` and `y` for `a` or `b`; `v` for `0` or `1`; `C` for a class
expression and `D` for a data range.

## 2. The forms and their sizes

**The size rule.** Every atom (a named class, `⊤`, `⊥`, a datatype and each of the atoms listed below) has size 1.
Every constructor adds 1 to the sizes of its operands. An axiom adds 1 to the sizes of the class expressions and
data ranges it contains, so an axiom without such operands has size 1, and a property chain adds 1 more. Names of
properties and individuals, literals and the numbers of cardinality restrictions add nothing. In particular, the
has-value forms `∃R.{x}` and `∃p.{v}` are atoms of size 1, while `∃R.{x}` written with `ObjectSomeValuesFrom` and a
nominal filler has size 2.

**Class expressions.**

| Form | Functional-Style Syntax | Operands | Size |
|---|---|---|---|
| `A`, `B`, `⊤`, `⊥` | `:A`, `:B`, `owl:Thing`, `owl:Nothing` | | 1 |
| `{a}`, `{b}`, `{a, b}` | `ObjectOneOf` | | 1 |
| `∃R.{x}` | `ObjectHasValue(R x)` | any `R` | 1 |
| `Self(S)` | `ObjectHasSelf(S)` | `S` only | 1 |
| `∃p.{v}` | `DataHasValue(p v)` | | 1 |
| `¬C` | `ObjectComplementOf` | | 1 + `C` |
| `C1 ⊓ C2`, `C1 ⊔ C2` | `ObjectIntersectionOf`, `ObjectUnionOf` | two different operands | 1 + `C1` + `C2` |
| `∃R.C`, `∀R.C` | `ObjectSomeValuesFrom`, `ObjectAllValuesFrom` | any `R` | 1 + `C` |
| `≥n S.C`, `≤n S.C`, `=n S.C` | `ObjectMinCardinality`, `ObjectMaxCardinality`, `ObjectExactCardinality` | `S` only, always with a filler | 1 + `C` |
| `∃p.D`, `∀p.D` | `DataSomeValuesFrom`, `DataAllValuesFrom` | | 1 + `D` |
| `≥n p.D`, `≤n p.D`, `=n p.D` | `DataMinCardinality`, `DataMaxCardinality`, `DataExactCardinality` | always with a data range | 1 + `D` |

**Data ranges.**

| Form | Functional-Style Syntax | Operands | Size |
|---|---|---|---|
| `rdfs:Literal`, `xsd:integer`, `xsd:string`, `:dt` | | | 1 |
| `{0}`, `{1}`, `{0, 1}` | `DataOneOf` | | 1 |
| `xsd:integer[≥ 1]`, `xsd:integer[≤ 0]` | `DatatypeRestriction` | | 1 |
| `¬D` | `DataComplementOf` | | 1 + `D` |
| `D1 ⊓ D2`, `D1 ⊔ D2` | `DataIntersectionOf`, `DataUnionOf` | two different operands | 1 + `D1` + `D2` |

**Axioms.** The table lists the axioms that the enumerator builds. The global restrictions of section 4 then remove
every ontology that is outside OWL 2 DL, for example one in which a functional property is not simple.

| Axiom | Operands | Size |
|---|---|---|
| `SubClassOf(C1 C2)` | ordered; `C1` and `C2` may be equal | 1 + `C1` + `C2` |
| `EquivalentClasses(C1 C2)`, `DisjointClasses(C1 C2)` | unordered; `C1` and `C2` different | 1 + `C1` + `C2` |
| `DisjointUnion(K C1 C2)` | `K` is `A` or `B` and may equal `C1` or `C2`; `C1` and `C2` unordered and different | 1 + `C1` + `C2` (`K` adds nothing) |
| `ObjectPropertyDomain(R C)`, `ObjectPropertyRange(R C)` | any `R` | 1 + `C` |
| `DataPropertyDomain(p C)` | | 1 + `C` |
| `DataPropertyRange(p D)` | | 1 + `D` |
| `DatatypeDefinition(:dt D)` | at most one per ontology, `D` without `:dt` | 1 + `D` |
| `ClassAssertion(C x)` | | 1 + `C` |
| `HasKey(C (R) ())`, `HasKey(C () (d))`, `HasKey(C (R) (d))` | `R` one of `r`, `r⁻`, `s`, `s⁻`, `U`; the data property only `d` | 1 + `C` |
| `SubObjectPropertyOf(R1 R2)` | ordered; `R1` and `R2` may be equal | 1 |
| `EquivalentObjectProperties(R1 R2)`, `DisjointObjectProperties(R1 R2)` | unordered; `R1` and `R2` different | 1 |
| `InverseObjectProperties(R1 R2)` | unordered; `R1` and `R2` may be equal | 1 |
| `SubObjectPropertyOf(ObjectPropertyChain(R1 R2) R3)` | each one of `r`, `r⁻`, `s`, `s⁻`, `U` | 2 |
| `Functional`, `InverseFunctional`, `Reflexive`, `Irreflexive`, `Symmetric`, `Asymmetric`, `TransitiveObjectProperty(R)` | any `R` | 1 |
| `SubDataPropertyOf(p q)` | `q` is `d`, `⊤D` or `⊥D` | 1 |
| `EquivalentDataProperties(d ⊥D)`, `DisjointDataProperties(d ⊥D)` | | 1 |
| `FunctionalDataProperty(p)` | | 1 |
| `ObjectPropertyAssertion(P x y)`, `NegativeObjectPropertyAssertion(P x y)` | `P` one of `r`, `s`, `U`, `⊥R` | 1 |
| `DataPropertyAssertion(p x v)`, `NegativeDataPropertyAssertion(p x v)` | | 1 |
| `SameIndividual(a b)`, `DifferentIndividuals(a b)` | | 1 |

**Where the universal and empty properties may occur.** `U` may stand wherever `R` stands, including property
axioms such as `U ⊑ r` and the chain `U ∘ U ⊑ r`, which OWL 2 DL permits; it does not occur in number or self
restrictions. `⊥R` may stand wherever `R` stands, except in property chains and in the property list of a key; the
class of a key may contain it, as in `HasKey(∃⊥R.{a} () (d))` (ontology 262 of the complete tier). The empty data property `⊥D` may stand wherever `p`
stands: in data restrictions, has-value atoms, domains, ranges, the data property axioms and data assertions, and in
the class of a key, but not in its property list. The universal data property `⊤D` occurs only as the superproperty of
`SubDataPropertyOf(d ⊤D)` or `SubDataPropertyOf(⊥D ⊤D)`, as SS §11.2 requires ("Restriction on
owl:topDataProperty"). Every interpretation satisfies an axiom with `⊤D` in this place, a fact that
`data-values-argument.md` uses.

**Each form once.** The enumerator builds every class expression, data range and axiom up to the largest size an
axiom may have, each exactly once. The operands of an unordered form are stored in one order only, so `C1 ⊓ C2` and
`C2 ⊓ C1` are one form, and so are `InverseObjectProperties(r s)` and `InverseObjectProperties(s r)`. The six
object property expressions therefore give 15 equivalence axioms, 15 disjointness axioms and 21 inverse axioms
(the 15 pairs of different expressions and the six with equal ones). An ontology is a set of different axioms.

## 3. The size bound of the complete tier

The complete tier is scope 4,4,4: one axiom of size at most 4, or two or three different axioms whose sizes add up
to at most 4. Two examples, both in the complete tier:

- Ontology 1219488, the key example of the paper:
  `HasKey(owl:Thing (owl:topObjectProperty) ())` has size 1 + 1 = 2 (the axiom and the atom `⊤`; the property list
  adds nothing), and `DifferentIndividuals(:a :b)` has size 1. The total is 3.
- Ontology 688899, the paper's ontology whose models are all infinite:
  `ObjectMinCardinality(2 ObjectInverseOf(:r) owl:Thing)` has size 1 + 1 = 2, so
  `ObjectPropertyDomain(owl:topObjectProperty ObjectMinCardinality(2 ObjectInverseOf(:r) owl:Thing))` has size
  1 + 2 = 3, and `FunctionalObjectProperty(:r)` has size 1. The total is 4.

By contrast, `SubClassOf(ObjectSomeValuesFrom(:r :A) ObjectAllValuesFrom(:s :B))` has size 1 + 2 + 2 = 5, which
exceeds the bound, so no ontology of the complete tier contains it.

The complete tier has 306,958 ontologies of one axiom, 966,935 of two and 1,487,442 of three, 2,761,335 in all
(the dataset record's `scope-4-4-4.tsv.xz`, one line per ontology: its number, a tab, and the ontology in
Functional-Style Syntax on one line).

## 4. The global restrictions of OWL 2 DL

An ontology enters the complete tier or the coverage tier only if `within_dl` accepts its axioms. The checks follow
SS §11; the first holds by construction.

- **`owl:topDataProperty`** occurs only as a superproperty (section 2).
- **Datatypes.** `:dt` has at most one definition, an ontology that uses `:dt` defines it, and the definition does
  not use `:dt`.
- **Simple properties.** A property is *composite* if it is `U` or `⊥R`, or if it or its inverse is the
  superproperty of a chain or is transitive (SS §11.1). The source also marks the inverses of `U` and `⊥R` as
  composite, which SS §11.1 does not list (see the paragraph after this list). The relation `→` comes from
  `SubObjectPropertyOf`, `EquivalentObjectProperties`, `InverseObjectProperties` and `SymmetricObjectProperty` and
  is closed under inverses; `→*` is its reflexive-transitive closure (SS §11.1). A property `R` is *simple* if no
  composite property `R'` has `R' →* R`. SS §11.2 ("Restriction on Simple Roles") requires simple properties in two
  places. First, every object number restriction and every self restriction, wherever it occurs in the ontology (a
  filler included), must restrict a simple property. Second, the axioms `FunctionalObjectProperty`,
  `InverseFunctionalObjectProperty`, `IrreflexiveObjectProperty`, `AsymmetricObjectProperty` and
  `DisjointObjectProperties` may name only simple properties.
- **The property hierarchy.** A strict partial order with the three conditions of SS §11.2 ("Restriction on the
  Property Hierarchy") must exist. The enumerator decides this exactly: for each choice among the forms that each
  chain axiom allows, it builds the least order that the choice needs and checks it. For a chain into an inverse,
  `w ⊑ R⁻`, it checks the conditions on the form `w⁻ ⊑ R` (the chain's properties inverted and in reverse order),
  which has the same meaning. SS §11.2 states the conditions for the form as written, so this is a convention of
  the enumerator, and its effect is that fewer ontologies pass: read literally, SS §11.2 admits `r ∘ r ⊑ r⁻`, while
  the enumerator rejects it, because `r⁻ ∘ r⁻ ⊑ r` needs `r⁻ < r` and hence `r < r`. The source comment of
  `regular` gives the reason for the convention.

**The inverses of `U` and `⊥R`.** Marking them as composite is stricter than the list of SS §11.1 as written.
Within scope 4,4,4, the list as written would admit 52,119 further representatives (2,813,454 instead of
2,761,335; 22,472,126 ontologies instead of 22,070,786 before the renamings). Each of them places `U` or `⊥R` below,
equal to or inverse to `r`, `s` or one of their inverses, and requires a property to be simple that only this
marking makes non-simple, as `SubObjectPropertyOf(U r)` with `FunctionalObjectProperty(r⁻)` does: `U → r` gives
`U⁻ → r⁻`, and `U⁻` is composite only under this marking. The OWL 2 DL profile checker of the OWL API 5.1.20
(`OWL2DLProfile`) reports all 52,119 outside the profile, each for the use of a non-simple property; on 2,000
representatives of the complete tier drawn at random, it reports none outside. The complete tier contains none of
the 52,119. `tools/simple-role-marking/` recounts these numbers and reruns the profile check; its README gives the
expected output and what the run needs.

**Two readings.** The restriction on simple roles can be read in two ways where a number restriction has a filler.

- *The suite's reading*, the one above, which is how SROIQ and the OWL API's profile checker read it: the property
  that a number restriction counts, or that a self restriction tests, must be simple; a restriction inside a filler
  is checked for its own property.
- *A stricter reading*: every object property anywhere inside a number or self restriction, its filler included,
  must be simple.

The two readings differ only for properties inside the filler of a number restriction. All counts of the suite use
the first reading. The release gives counts under the stricter reading for the following populations only, not for
the whole complete tier. Of the 8,814 ontologies of the complete tier on which the answers of NRESE 0.1.0, HermiT
1.4.5.519 and Openllet 2.6.5 differ, 8,649 remain in OWL 2 DL and 165 do not. None of the nine minimal examples of
group O10 remains, and every other group keeps at least one example. Of the 218 tests of `derivations-218.tsv`, 212
on 211 examples remain, 191 of them on 190 examples without a property chain. `tools/recount_legality.py <record>`
recounts these numbers from the dataset record. For the questions without finite witnesses,
`questions-without-finite-witnesses.md`, section 10, gives the counts on both readings.

## 5. Features

For the coverage tier the grammar's constructs are named by 67 *features* (the enum `Feature` in `scope.rs`). The
features of an axiom are computed by `axiom_features`: its axiom type, the constructors of its class expressions and
data ranges, and the built-in properties and inverses it uses. A few cases differ from a count of the names in the
axiom: a property inclusion with a chain has the feature `Chain` and not `SubObjectPropertyOf`; the two facet
restrictions have `Facet` and not `Integer`; a datatype definition also has `Defined`; and the class `K` of a
disjoint union adds no feature. An ontology has the features of its axioms.

| Kind | Features |
|---|---|
| Class expressions (20) | `Class`, `Thing`, `Nothing`, `OneOf`, `HasValue`, `HasSelf`, `DataHasValue`, `Not`, `And`, `Or`, `Some`, `All`, `Min`, `Max`, `Exact`, `DataSome`, `DataAll`, `DataMin`, `DataMax`, `DataExact` |
| Properties (5) | `Inverse`, `TopObject`, `BottomObject`, `TopData`, `BottomData` |
| Data ranges (9) | `Literal`, `Integer`, `String`, `Defined`, `DataOneOf`, `Facet`, `DataNot`, `DataAnd`, `DataOr` |
| Axioms (33) | `SubClassOf`, `EquivalentClasses`, `DisjointClasses`, `DisjointUnion`, `SubObjectPropertyOf`, `Chain`, `EquivalentObjectProperties`, `DisjointObjectProperties`, `InverseObjectProperties`, `ObjectPropertyDomain`, `ObjectPropertyRange`, `Functional`, `InverseFunctional`, `Reflexive`, `Irreflexive`, `Symmetric`, `Asymmetric`, `Transitive`, `SubDataPropertyOf`, `EquivalentDataProperties`, `DisjointDataProperties`, `DataPropertyDomain`, `DataPropertyRange`, `FunctionalDataProperty`, `DatatypeDefinition`, `HasKey`, `ClassAssertion`, `ObjectPropertyAssertion`, `NegativeObjectPropertyAssertion`, `DataPropertyAssertion`, `NegativeDataPropertyAssertion`, `SameIndividual`, `DifferentIndividuals` |

A *feature triple* is covered when its three features occur together in one ontology, in the same axiom or in
different ones. There are 47,905 triples (67 choose 3). The coverage tier's ontologies are drawn by the greedy
procedure `covering` from the same forms, with axioms of size at most 4 each; the README gives its counts. This page
does not describe that selection. Its parameters are set in `Covering::campaign` (three to six axioms per ontology,
and the seed) and `Covering::tables` (axioms of size at most 4), and its search is the function `covering`, all in
`scope.rs`; the binary `scope` calls them for `--covering`.

## 6. Renamings and representatives

Five swaps act on the vocabulary: `A` with `B`; `r` with `s`; `r` with `r⁻`; `s` with `s⁻`; `a` with `b`. Each is
applied or not, which gives 2⁵ = 32 renamings, the identity included; the paper calls the images of an ontology its
*symmetric variants*. On a property, the swaps of `r` with `r⁻` and of `s` with `s⁻` are applied first, each chosen
for the property as it stands, and then the swap of `r` with `s` (`Symmetry::role` in `scope.rs`). A renaming maps
every axiom of the grammar to an axiom of the grammar: the operands of an unordered form are sorted again, an
assertion whose property becomes an inverse is written as the assertion of the named property with the two
individuals swapped (`r(a, b)` becomes `r(b, a)` under the swap of `r` with `r⁻`), and data properties and
literals stay fixed.

An ontology and its image are in general not equivalent: `A(a)` and `B(a)` have different models. Their answers
correspond, though. Applying the renaming to an interpretation, that is, exchanging the extensions of `A` and `B`
or of `r` and `s`, replacing the extension of `r` or `s` by its converse, or exchanging the elements that `a` and
`b` denote, turns every model of an ontology into a model of its image, and back. So an ontology and its image have
the same answers once the questions are renamed too: swapping `A` and `B`, for example, exchanges the questions on
`A` and those on `B`.

The enumerator lists all axioms in one fixed order and writes an ontology as the ascending list of the positions of
its axioms. The order is by size and then by the order that Rust derives for the type `Ax` in `scope.rs`: the axiom
type in the order of its declaration, then the operands, where class expressions and data ranges are compared by
their positions in the tables that `build_classes` and `build_ranges` fill. The enumerator keeps an ontology only if
none of its 32 images has a lexicographically smaller list (the function `least`). The choice of each
representative thus depends on this order in every detail; this page gives the order in outline only, and the
source fixes the released set.

Call the set of ontologies that the renamings map onto each other an *orbit*. The complete tier holds one ontology
of each orbit, its *representative*, and no other member of it; the answers of the other members follow from the
representative's by the renaming. A reasoner whose behaviour depends on the names themselves, for example on which
class is called `A`, is tested there on the representative only. The minimal examples are not reduced in this way:
`w0005` and `w0006`, for instance, are images of each other under the swap of `a` and `b`, and both are tested. The
binary `scope_orbits` of the enumerator prints, for each representative, how many different ontologies its
renamings produce; these numbers add up to 22,070,786, the number of ontologies that the 2,761,335 representatives
stand for.

## 7. What the grammar leaves out

- Datatypes other than `rdfs:Literal`, `xsd:integer`, `xsd:string` and `:dt`; literals other than the integers
  0 and 1; facets other than the two above; string literals.
- Annotations, annotation axioms, imports, anonymous individuals, and entities beyond the vocabulary of section 1.
- Cardinality restrictions without a filler. The grammar writes `≥n S.⊤` and `≥n p.rdfs:Literal` instead, which
  have the same meaning (DS §2.2.3, Table 4).
- Number and self restrictions on `U` or `⊥R`. These properties are composite (SS §11.1), so no OWL 2 DL ontology
  has such a restriction.
- More than two operands in an intersection, union, equivalence or disjointness, and more than two summands in a
  disjoint union (besides its class `K`); chains longer than two; keys whose property list holds more than one
  object property, or `⊥R`, `⊥D` or `⊤D`; chains with `⊥R`.
- Property assertions on an inverse. `ObjectPropertyAssertion(r⁻ a b)` means the same as
  `ObjectPropertyAssertion(r b a)`, which the grammar has.
- The eleven questions are fixed (`translation.md`, section 4); entailments of property axioms, returned data
  values and conjunctive queries are not among them.

## 8. Running the enumerator

From `src/enumerator` (Rust, the version pinned in `rust-toolchain.toml`):

```bash
cargo run --release --locked --bin scope -- --scope 4,4,4 --count        # ontologies per number of axioms, and per feature
cargo run --release --locked --bin scope -- --scope 4,4,4 --out FILE     # the complete tier, one ontology per line
cargo run --release --locked --bin scope -- --covering 3 --count         # the coverage tier: triples covered
cargo run --release --locked --bin scope_orbits -- --scope 4,4,4 > orbits.tsv   # per representative: the size of its set
```
