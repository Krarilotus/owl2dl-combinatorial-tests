# Why the 218 answers follow: written derivations

These are the written arguments behind the paper's section on the answers that three systems share and a proof contradicts. For 218 tests on 217 minimal ontologies,
HermiT, Openllet and JFact return the same answer, and Vampire prints a refutation of it (each refutation also
confirmed by E 3.5.14, `evidence/e-prover/`). The arguments below show from the OWL 2 Direct Semantics why the
suite's expected answer holds. They explain the expected answers; why the three systems miss them is open.

`derivations-218.tsv` assigns each of the 218 tests its argument and reason, beside its logical axioms and the
conclusion:

| Argument | Reason | Tests |
|---|---|---:|
| P1a | a key equates the two names, which contradicts an explicit inequality (`distinct names`) | 157 |
| P1a | … which creates a forbidden loop | 8 |
| P1a | … which makes a positive and a negative object property assertion refer to the same pair | 11 |
| P1a | … which puts the same data value on both sides of such a conflict | 8 |
| P1b | … and a class assertion for one name entails it for the other | 4 |
| P2a | a property forced to be universal, and a negative assertion excludes a pair | 7 |
| P2b | `U ∘ U` included in a property that must be empty | 21 |
| P3 | the key's class `∃U.A` forces `A` to be empty (`w0903`, two tests) | 2 |

P1, P2 and P3 are the three arguments of that section of the paper: key equality (188
tests), universal properties (28 tests) and an empty class (two tests on one example).

The proofs are by the OWL 2 Direct Semantics (W3C Recommendation, Second Edition, 11 December 2012;
https://www.w3.org/TR/owl2-direct-semantics/; "DS" below).

**Notation.**
- `U` is `owl:topObjectProperty`.
- `⊥R` is `owl:bottomObjectProperty`.
- `Δ` is the object domain of an interpretation `I`, "a nonempty set" (DS §2.2).
- `V` is the vocabulary w.r.t. which consistency and entailment are taken (DS §2.5): the signature of the ontology plus the query's entities. Every ontology here uses only the individuals `a` and `b`, the classes `A` and `B`, the object properties `r` and `s`, and the data property `d`, and `a` and `b` are in `V`.

**The clauses used:**
- **(T)** DS §2.2, the object property interpretation: "(owl:topObjectProperty)OP = ΔI × ΔI", and `(owl:bottomObjectProperty)OP = ∅`.
- **(NAMED)** DS §2.2: "NAMED is a subset of ΔI such that (a)I ∈ NAMED for each named individual a ∈ VI". Each interpretation chooses its `NAMED`; it contains `aᴵ` and `bᴵ`.
- **(K)** DS §2.3.5, Table 9, `HasKey(CE (OPE1 … OPEm) (DPE1 … DPEn))`: for `x` and `y` in `(CE)ᶜ ∩ NAMED`, if each `OPEi` has a `zᵢ ∈ NAMED` with `(x, zᵢ), (y, zᵢ) ∈ (OPEi)ᴼᴾ`, and each `DPEj` a shared literal value, then `x = y`.
- **(P)** DS §2.3.2: property inclusions, equivalences, inverses and chains as inclusions, equalities, converses and compositions of relations.
- **(A)** DS §2.3.6, Table 10: `SameIndividual`, `DifferentIndividuals`, class and property assertions and their negations.
- **(C)** DS §2.3.2, Table 6: object property characteristics (reflexive, irreflexive, asymmetric, …) and disjoint properties.
- **Entailment and consistency** (DS §2.5): w.r.t. the datatype map and `V`.

## Lemma 1. A key over a universal property makes named members of its class equal

Let `O` contain `HasKey(CE (R) ())`, and let `I` be a model of `O` in which `Rᴵ = Δ × Δ`. If `x` and `y` are in `(CE)ᴵ ∩ NAMED`, then `x = y`.

*Proof.* Take `z := x ∈ NAMED`. Then `(x, z)` and `(y, z)` are in `Δ × Δ = Rᴵ`. By (K), `x = y`. ∎

## Lemma 2. U below a property makes it universal

If every model of `O` has `Uᴵ ⊆ Rᴵ`, then `Rᴵ = Δ × Δ` in every model of `O`. This holds, by (P) and (T), whether `R` is reached by:
- an asserted `U ⊑ R`;
- a chain of inclusions starting at `U`;
- an equivalence with such a property;
- the inverse of such a property, since the converse of `Δ × Δ` is `Δ × Δ`;
- a chain `U ∘ U ⊑ R`, since for any `(x, y)`, taking `z := x` gives `(x, x) ∈ Uᴵ` and `(x, y) ∈ Uᴵ`, so `(x, y) ∈ (U ∘ U)ᴵ`.

∎

## P1. Keys over a universal property

Let `O` contain `HasKey(CE (R) ())` where `R` is `U` or, by Lemma 2, universal in every model, and let `aᴵ, bᴵ ∈ (CE)ᴵ` in every model. The last condition holds in either of two ways:
- `CE` is `Δ` by its own semantics: `≥0 ·`; `≤n` over an empty filler; `≤1 r.{a}`; `∀⊥R.X`; `∀r.⊤`; `¬⊥`; `∃U.⊤`; `HasValue(U a)`; and the like (each test's class is in `derivations-218.tsv`).
- `CE` contains `a` and `b` because of the other axioms: `{a, b}`; `Self(r)` with `r` reflexive; `HasValue(r a)` with `r` universal.

Then, by Lemma 1 and (NAMED), `aᴵ = bᴵ` in every model of `O`.

**P1a (inconsistency).** `O` is inconsistent if it also contains any axiom that no interpretation with `aᴵ = bᴵ` satisfies:
- `DifferentIndividuals(a b)`;
- `r(a, b)` with `r` irreflexive or asymmetric, or with `r` disjoint from `r⁻`;
- `¬r(a, b)` with `r` reflexive;
- `r(x, y)` and `¬r(x', y')` that coincide once `a = b`;
- `d(a, v)` with `¬d(b, v)`.

*Proof.* Every model has `aᴵ = bᴵ`, and that axiom forbids it by (A) or (C). So there is no model. ∎

**P1b (an entailment).** If `O` also contains `ClassAssertion(A a)`, then `O ⊨ b : A`, and symmetrically for `ClassAssertion(A b)`.

*Proof.* In every model, `bᴵ = aᴵ ∈ Aᴵ`. ∎

The non-entailments in the same answers (for example `⊤ ⊑ A` false) are shown by a model with an element outside `NAMED`, taking `NAMED = {aᴵ, bᴵ}`.

## P2. A universal property that must not be universal

Let `R` be universal in every model of `O` by Lemma 2.

**P2a.** If `O` contains `NegativeObjectPropertyAssertion(R x y)` (or with `R⁻`), then `O` is inconsistent.

*Proof.* `(xᴵ, yᴵ) ∈ Rᴵ`, which (A) forbids. ∎

**P2b.** If every model has `Rᴵ = ∅` as well (`R ⊑ ⊥R`, or `R` equivalent to `⊥R`, or `R` the inverse of such a property, since the converse of `∅` is `∅`), then `O` is inconsistent.

*Proof.* `Δ × Δ ≠ ∅`, since `Δ` is nonempty (DS §2.2). ∎

## P3. A key whose class U-reaches A (`w0903`)

Let `O = { HasKey(∃U.A (U) ()), DifferentIndividuals(a b) }`. Then `O` is consistent, `A` is unsatisfiable, and so `A ⊑ B`.

*Proof.*
- `(∃U.A)ᴵ` is `Δ` if `Aᴵ ≠ ∅`, and `∅` otherwise.
- If `Aᴵ ≠ ∅`, then `aᴵ, bᴵ ∈ (∃U.A)ᴵ ∩ NAMED`, so `aᴵ = bᴵ` by Lemma 1, which `DifferentIndividuals` forbids. So `Aᴵ = ∅` in every model.
- A model: `Δ = {1, 2}`, `aᴵ = 1`, `bᴵ = 2`, `Aᴵ = Bᴵ = ∅`, `NAMED = {1, 2}`. Then `(∃U.A)ᴵ = ∅`, and the key holds vacuously. ∎

## Decidability (DS §2.5)

In every ontology here, the cardinality restrictions and `ObjectHasSelf` use only `r`, `s`, `d` or `⊥R`, never a property that U is below. So the restriction to simple property expressions holds, and each is an OWL 2 DL ontology.

## The 58 examples with `U` in a property axiom

Of the 217 examples, 58 name `U` in a `SubObjectPropertyOf`, `EquivalentObjectProperties` or
`InverseObjectProperties` axiom (column `logical_axioms` of `derivations-218.tsv`); 21 of them, the examples of P2b,
contain the chain `U ∘ U ⊑ R`. They are within OWL 2 DL as the suite reads it (`grammar.md`, section 4). A reader may
still want to set them aside, for two reasons:
- Here OWL 2 DL goes beyond the published syntax of SROIQ, whose role inclusions name `U` on neither side [1,
  Definition 2].
- The chain `U ∘ U ⊑ R` is regular as the enumerator checks it, and under the literal regularity condition of OWL 2
  (Structural Specification, Section 11.2), satisfiability is undecidable in general [2, Section 8.4; 3, Proposition 5.5].

Without these 58 examples, 160 of the 218 tests remain, on 159 examples that each have a key over `U`.

- [1] I. Horrocks, O. Kutz, U. Sattler. The Even More Irresistible SROIQ. In: Proceedings of the 10th International
  Conference on Principles of Knowledge Representation and Reasoning (KR 2006), AAAI Press, 2006, 57–67.
- [2] R. Hoehndorf. Building an OWL 2 DL reasoner with coding agents: development method and system description.
  arXiv:2612.07506, 2026.
- [3] H. Cardoso Ferreira de Araújo. Cycles at the Edge of Decidability: SABRINA, a Kernel-Verified SROIQ(D) OWL 2 DL
  Reasoner. Zenodo preprint, 2026, doi:10.5281/zenodo.24521415.
