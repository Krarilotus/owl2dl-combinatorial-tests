# Why ten more answers follow: written derivations

This file adds to `derivations-218.md` and uses its notation, clauses, Lemma 1, Lemma 2 and argument P1.

## The ten tests

On ten tests of the quick core outside the 218, HermiT, Openllet and JFact return the same answer, and Vampire
prints a refutation of it:
- the consistency tests of seven minimal examples (`w0875`, `w1382`, `w1417`, `w1479`, `w1867`, `w1979`, `w1980`);
- three tests of the coverage tier (`cov-c1860-consistent`, `cov-c1971-a_in_A`, `cov-c2643-a_in_A`).

E 3.5.14 independently reports each of the ten translated problems unsatisfiable (`evidence/e-prover/`,
`runs/proved60_results.tsv`). Openllet's answer on `cov-c1971-a_in_A` carries a logged warning. Under
`per-test-results/PROTOCOL-first-run.md` it counts as a warned difference.

The arguments below show from the OWL 2 Direct Semantics why the suite's expected answer holds. They explain the
expected answers; why the three systems miss them is open.

`derivations-10.tsv` assigns each test its argument and reason, beside its logical axioms and the conclusion, in the
columns of `derivations-218.tsv`. Its `earlier_witness` column gives the row of the same ontology in an earlier
index of the minimal examples that is not part of this release, and `-` where the ontology is not in that index.

| Argument | Reason | Tests |
|---|---|---:|
| P1a | a key equates the two names, which contradicts an explicit inequality (`distinct names`) | 3 |
| P1a | … while a reflexive property requires the loop that a negative assertion denies (`required loop denied`) | 5 |
| P1b′ | … and a class membership entailed for one name is entailed for the other (`entailed membership transfers`) | 2 |

**What is new here.**
- The case "`¬r(a, b)` with `r` reflexive" is listed in P1a of `derivations-218.md`, but none of the 218 tests
  uses it. No test of the 218 has a `ReflexiveObjectProperty` axiom; all seven minimal examples here have one.
- P1b′ is P1b with a wider hypothesis (below).

## Clauses

These are the clauses of `derivations-218.md`, with one correction and three additions. All are from DS, the
Direct Semantics, Second Edition.
- **(C), corrected location.** The object property characteristics (reflexive, irreflexive, asymmetric, functional,
  transitive, …) and disjoint and inverse properties are in DS §2.3.2, Table 6. DS §2.3.3 (Table 7) holds the data
  property axioms, among them `EquivalentDataProperties`.
- **(Inv)** DS §2.2.1, Table 1: `ObjectInverseOf(OP)` is interpreted as `{ (x, y) | (y, x) ∈ OPᴼᴾ }`.
- **(CE)** DS §2.2.3, Table 4, the class expressions used here:
  - `ObjectOneOf`, `ObjectSomeValuesFrom`, `ObjectAllValuesFrom`, `ObjectHasValue`, `ObjectHasSelf`;
  - `ObjectMinCardinality` and `ObjectMaxCardinality` with a filler;
  - `DataAllValuesFrom`, `DataSomeValuesFrom` and `DataMaxCardinality`.
- **(CA)** DS §2.3.1, Table 5: `EquivalentClasses`, and `DisjointUnion(C CE1 … CEn)`, which is satisfied when
  `Cᶜ = CE1ᶜ ∪ … ∪ CEnᶜ` and the `CEjᶜ` are pairwise disjoint.

## P1b′. An entailed membership transfers

Let O satisfy the hypotheses of P1, so that `aᴵ = bᴵ` in every model of O. If `bᴵ ∈ Aᴵ` in every model of O (that is,
`O ⊨ b : A`), then `O ⊨ a : A`. The same holds with `a` and `b` exchanged.

*Proof.* In every model, `aᴵ = bᴵ ∈ Aᴵ`. ∎

P1b of `derivations-218.md` is the special case where O contains `ClassAssertion(A b)`. Its proof uses nothing beyond
`b ∈ A` in every model. In the two tests here, `b ∈ A` follows from `DisjointUnion(A … ObjectOneOf(b) …)` by (CA),
using only the direction from the part `{b}` into `A`.

## The seven minimal examples (P1a)

Each has `ReflexiveObjectProperty(:r)` and a key `HasKey(CE (owl:topObjectProperty) ())`. Its property U is `Δ × Δ`
by (T).

The key's class contains `aᴵ` and `bᴵ` in every model:
- `Self(r)` (`w0875`, `w1382`): by (C) Reflexive, `(x, x) ∈ rᴵ` for every x, so `Self(r)ᴵ = Δ` by (CE).
- `Self(r⁻)` (`w1479`, `w1867`): by (Inv), `(x, x) ∈ (r⁻)ᴵ` iff `(x, x) ∈ rᴵ`, so this is again `Δ`.
- `{a, b}` (`w1417`): by (CE).
- `HasValue(U a)`, `HasValue(U b)` (`w1979`, `w1980`): `{x | (x, aᴵ) ∈ Δ × Δ} = Δ` by (CE) and (T).

So `aᴵ = bᴵ` in every model, by Lemma 1 and (NAMED). Each ontology also contains one axiom that no interpretation
with `aᴵ = bᴵ` and reflexive `r` satisfies:
- `DifferentIndividuals(:a :b)` (`w0875`, `w1479`), forbidden by (A);
- `NegativeObjectPropertyAssertion(:r :a :b)` (the other five). Reflexivity puts `(aᴵ, aᴵ) = (aᴵ, bᴵ)` into `rᴵ`,
  which (A) forbids.

Suppose I were a model. Then both facts hold in I and contradict each other, so there is no model. ∎

## `cov-c1860-consistent` (P1a, distinct names)

Two of the six axioms suffice: `HasKey(∀r⁻.∀⊥R.HasValue(s⁻ a) (U) ())` and `DifferentIndividuals(:a :b)`.

Suppose I were a model.
1. By (T), `⊥Rᴵ = ∅`. By (CE), `(∀⊥R.X)ᴵ = Δ` for any X, and then `(∀r⁻.Δ)ᴵ = Δ`. So the key's class is `Δ`, which
   is on P1's list (`∀⊥R.X`).
2. Lemma 1 gives `aᴵ = bᴵ`, which (A) forbids.

So there is no model. ∎

The other axioms say four things:
- `Self(r)` is empty.
- `r = s`, from `InverseObjectProperties(r⁻, s)` by (C) and (Inv).
- A second key's class `∃⊥R.…` is empty.
- b has no r-predecessor with an integer d-value of at least 1.

Removing the key or the inequality gives a model (Δ = {u} without the inequality; Δ = {u, v} with `aᴵ = u ≠ bᴵ = v`
without the key; r, s, d empty in both).

## `cov-c1971-a_in_A` (P1b′)

The ontology has these axioms:
- `DisjointUnion(:A ObjectOneOf(:b) ObjectSomeValuesFrom(:s :B))`;
- `FunctionalObjectProperty(ObjectInverseOf(:s))`;
- `TransitiveObjectProperty(owl:bottomObjectProperty)`;
- `EquivalentDataProperties(:d owl:bottomDataProperty)`;
- two keys over U, whose classes are `≤0 r⁻.(≥0 s.⊥)` and `≥0 r⁻.(∀r.HasValue(r⁻ b))`.

The proof:
1. By (CE), `(≥0 r⁻.X)ᴵ = Δ` for any X, a class on P1's list (`≥0 ·`). So the second key gives `aᴵ = bᴵ` by Lemma 1.
2. By (CA), `bᴵ ∈ Aᴵ` in every model.
3. P1b′ gives `O ⊨ a : A`. ∎

The entailment does not hold vacuously. Let u be an object outside the data domain (DS §2.2 makes the two domains
disjoint), and keep the standard data domain and datatypes. A model:
- Δ = NAMED = {u}, `aᴵ = bᴵ = u`;
- `Aᴵ = {u}`, `Bᴵ = ∅`, r, s and d empty.

Every axiom holds in it. The disjoint union is {u} = {u} ∪ ∅ with disjoint parts, and both keys hold because NAMED
has one element.

## `cov-c2643-a_in_A` (P1b′)

The ontology has these axioms:
- `DisjointUnion(:A DataAllValuesFrom(:d DataOneOf("0"^^xsd:integer)) ObjectOneOf(:b))`;
- `EquivalentObjectProperties(owl:topObjectProperty ObjectInverseOf(:r))`;
- `InverseObjectProperties(:r :s)`;
- `HasKey(∃r⁻.∀r⁻.HasValue(s b) (r⁻) ())`;
- `NegativeDataPropertyAssertion(:d :a "0"^^xsd:integer)`.

The proof:
1. By Lemma 2 (equivalence with U), `(r⁻)ᴵ = Δ × Δ`, hence `rᴵ = Δ × Δ` by (Inv). By (C) InverseObjectProperties,
   `sᴵ` is the converse of `rᴵ`, so `sᴵ = Δ × Δ`.
2. By (CE):
   - `HasValue(s b)ᴵ = Δ`;
   - `(∀r⁻.Δ)ᴵ = Δ`;
   - `(∃r⁻.Δ)ᴵ = Δ`, because Δ is nonempty (DS §2.2).
   So the key's class is `Δ`. Its property `r⁻` is universal by step 1, and Lemma 1 gives `aᴵ = bᴵ`.
3. By (CA), `bᴵ ∈ Aᴵ`. P1b′ gives `O ⊨ a : A`. ∎

The entailment does not hold vacuously. With u as above, a model is:
- Δ = NAMED = {u}, `aᴵ = bᴵ = u`;
- `rᴵ = sᴵ = {(u, u)}`, `dᴵ = {(u, 1)}` where 1 is the integer one;
- `Aᴵ = {u}`, `Bᴵ = ∅`.

Every axiom holds in it:
- `(∀d.{0})ᴵ = ∅`, so `Aᴵ = ∅ ∪ {u}`, with disjoint parts.
- `(r⁻)ᴵ = Δ × Δ`, and r is the converse of s.
- The key holds because NAMED has one element.
- `(u, 0) ∉ dᴵ`.

The negative data assertion plays no part in the entailment.

## Decidability (DS §2.5) and the global restrictions

Every cardinality restriction and `ObjectHasSelf` here uses r, r⁻, s or s⁻, never a property that U or ⊥R lies
below. By test:
- `w0875`, `w1382`, `w1479`, `w1867`: `Self(r)` or `Self(r⁻)`.
- `c1860`: `Self(r)` and `≤0 r⁻`.
- `c1971`: `≤0 r⁻`, `≥0 s`, `≥0 r⁻`. Under the stricter reading of the release's `tools/recount_legality.py`,
  which also checks properties inside fillers, the filler `∀r.HasValue(r⁻ b)` adds r.
- `c1971`'s `FunctionalObjectProperty(ObjectInverseOf(:s))` needs `s⁻` to be simple.
- `w1417`, `w1979`, `w1980` and `c2643` make no simplicity demand.

Composite expressions and the hierarchy:
- `c1971`'s `TransitiveObjectProperty(owl:bottomObjectProperty)` makes ⊥R and its inverse composite (Structural
  Specification §11.1). Neither is connected to r or s.
- In `c2643`, U ≡ r⁻ makes r⁻ and s non-simple under the literal §11.1, and r and s⁻ as well under the release
  checker's convention that also treats the inverse of U as composite. Nothing in `c2643` must be simple.
- No ontology has a property chain.

So each of the ten is an OWL 2 DL ontology under both readings. `c2643` is the only one with U in a property axiom
(`EquivalentObjectProperties`), which the published syntax of SROIQ excludes.
