# Why the answers of the fourteen group examples follow: written derivations

The 2,491 minimal examples fall into 14 groups, named by the system whose answer differed from NRESE 0.1.0's when the
example was selected (H for HermiT 1.4.5.519, O for Openllet 2.6.5) and a number (README, "Names in the paper and in
the files"; the rules are in `tools/groups/`). This page takes one example of each group, the fourteen in the table
below. For each, it derives from the OWL 2 Direct Semantics the expected answer to every question on which the
group's system gave a different answer, when the example was selected or as a mismatch on the quick core; it gives
a model where the expected answer needs one, and states what the system answered. It then gives the counts of the
groups and of the 217 examples that belong to two groups, and an observation on the example of group H5.

The derivations explain the expected answers. Why a system gave a different answer is not examined here.

This page uses the notation and the clauses of `derivations-218.md` (`Δ`, `U`, `⊥R`, `V`, and the clauses (T),
(NAMED), (K), (P), (A), (C)) and the clauses (Inv), (CE) and (CA) of `derivations-10.md`. It adds two, from DS, the
Direct Semantics, Second Edition:
- **(CE-D)** DS §2.2.3, Table 4: `DataMaxCardinality(n DPE DR)` is `{ x | #{ y | (x, y) ∈ DPEᴰᴾ and y ∈ DRᴰᵀ } ≤ n }`.
- **(DP)** DS §2.2 and §2.3.3, Table 7: `(owl:bottomDataProperty)ᴰᴾ = ∅`, and `SubDataPropertyOf(DPE1 DPE2)` holds
  when `DPE1ᴰᴾ ⊆ DPE2ᴰᴾ`.

Each section names the example's logical axioms (every ontology also declares `A`, `B`, `r`, `s`, `d`, `a`, `b`).
It then gives the expected answers that the system missed, each with the kind of evidence for it in the quick core,
and the system's answers when the example was selected (`tools/groups/witness-answers.tsv`). "On the quick core"
refers to the system's answers in the first run (`per-test-results/<system>/results.tsv.gz`). The second run
(`per-test-results/second-run/<system>/tests.tsv.gz`, which also repeats the first run's answer) ran each test with
a mismatch three more times and did not repeat a test that the system had answered as expected. The first run has
repeats of its own on selected ontologies (`per-test-results/RUNS.md`), which this page does not use, except in the
last section. A model is given with the object domain, the denotations of `a` and `b`, the extensions of `A`, `B`, `r`, `s` and `d` that are not
empty, and `NAMED`; the other extensions of `A`, `B`, `r`, `s` and `d` are empty. The built-in classes and
properties have the extensions that DS §2.2 fixes (`owl:Thing` is the object domain, `U` relates every pair of
objects, `owl:topDataProperty` every object to every data value), and any data domain of the OWL 2 datatype map
that is disjoint from the object domain will do.

| Group | Example | Examples in the group | An expected answer the system missed |
|---|---|---:|---|
| H1 | `w1267` | 60 | inconsistent |
| H2 | `w0054` | 201 | `b` is in `A` |
| H4 | `w0132` | 21 | `b` is not entailed to be in `A` |
| H5 | `w0001` | 1 | `a` is in `A` |
| O1 | `w0005` | 996 | `⊤ ⊑ A` |
| O2 | `w0072` | 424 | inconsistent |
| O3 | `w0002` | 392 | `A` is satisfiable |
| O4 | `w0011` | 227 | `⊤ ⊑ A` |
| O5 | `w0061` | 126 | `A` is unsatisfiable |
| O6 | `w0310` | 178 | inconsistent |
| O8 | `w0023` | 47 | consistent |
| O9 | `w1200` | 8 | inconsistent |
| O10 | `w1362` | 9 | `A` is satisfiable |
| O11 | `w1729` | 18 | inconsistent |

## H1. A property that includes `U`, and a negative assertion (`w1267`)

Axioms: `SubObjectPropertyOf(owl:topObjectProperty :r)`, `InverseObjectProperties(:r :s)`,
`NegativeObjectPropertyAssertion(:r :a :a)`. Expected: inconsistent (a proof). HermiT answered consistent, when the
example was selected and on the quick core.

*Derivation.* By (T), `Uᴵ = Δ × Δ`, and by (P), `Uᴵ ⊆ rᴵ`, so `(aᴵ, aᴵ) ∈ rᴵ`. The negative assertion requires
`(aᴵ, aᴵ) ∉ rᴵ` (A). No interpretation satisfies both, so the ontology has no model. ∎

The inconsistency needs only the first and the third axiom. The second is in the example because the example is
minimal for the difference between the answers, not for the inconsistency: on the first and third axioms alone, the
answers of NRESE 0.1.0, HermiT and Openllet did not differ.

## H2. A key over `U` and a class assertion (`w0054`)

Axioms: `HasKey(owl:Thing (owl:topObjectProperty) ())`, `ClassAssertion(:A :a)`. Expected: `b` is in `A` (a
proof). HermiT answered "not entailed", when the example was selected and on the quick core. Openllet answered the
same, so the example is also in group O2.

*Derivation.* `aᴵ` and `bᴵ` are in `NAMED` (NAMED) and in `owl:Thing`, so Lemma 1 of `derivations-218.md` gives
`aᴵ = bᴵ`. With the assertion, `bᴵ = aᴵ ∈ Aᴵ` in every model. ∎ This is argument P1b of `derivations-218.md`.

## H4. A class equal to `∀U.A` or `{a}` (`w0132`)

Axiom: `DisjointUnion(:A ObjectAllValuesFrom(owl:topObjectProperty :A) ObjectOneOf(:a))`. Expected: `a` is in `A`
(a proof), and `b` is not entailed to be in `A` (a model). HermiT answered that `b` is in `A`, when the example was
selected and on the quick core.

*Derivation.* By (CA), `Aᴵ = (∀U.A)ᴵ ∪ {aᴵ}` and `(∀U.A)ᴵ ∩ {aᴵ} = ∅`. By (CE) and (T), an element is in
`(∀U.A)ᴵ` when every element of `Δ` is in `Aᴵ`, so `(∀U.A)ᴵ` is `Δ` if `Aᴵ = Δ` and empty otherwise. If `Aᴵ = Δ`,
then `(∀U.A)ᴵ = Δ` contains `aᴵ`, against the disjointness. So `Aᴵ ≠ Δ`, `(∀U.A)ᴵ = ∅` and `Aᴵ = {aᴵ}` in every
model: `a` is in `A`, and `b` is in `A` only in models where `bᴵ = aᴵ`.

*A model in which `b` is not in `A`.* `Δ = {1, 2}`, `aᴵ = 1`, `bᴵ = 2`, `Aᴵ = {1}`, `NAMED = {1, 2}`. Since
`2 ∉ Aᴵ`, `(∀U.A)ᴵ = ∅`; then `(∀U.A)ᴵ ∪ {1} = {1} = Aᴵ` and `∅ ∩ {1} = ∅`. ∎

## H5. A class equal to `B` or not `B` (`w0001`)

Axiom: `DisjointUnion(:A :B ObjectComplementOf(:B))`. Expected: `B ⊑ A`, `⊤ ⊑ A`, and `a` and `b` are in `A` (all by
proofs). When the example was selected, HermiT answered "entailed" for `⊤ ⊑ A` and `B ⊑ A`, and "not entailed"
for `A(a)` and `A(b)`. On the quick core it gave all four expected answers (see "An answer that depended on reusing a reasoner"
below).

*Derivation.* By (CA), `Aᴵ = Bᴵ ∪ (Δ \ Bᴵ) = Δ`, and `Bᴵ ∩ (Δ \ Bᴵ) = ∅` holds in every interpretation. So `A`
contains every element: `⊤ ⊑ A`, `B ⊑ A`, and `aᴵ, bᴵ ∈ Aᴵ`. ∎

## O1. Everything is `U`-related to `a` (`w0005`)

Axiom: `SubClassOf(ObjectHasValue(owl:topObjectProperty :a) :A)`. Expected: `B ⊑ A`, `⊤ ⊑ A`, and `a` and `b` are in
`A` (all by proofs). Openllet answered "not entailed" for `B ⊑ A`, `⊤ ⊑ A` and `b` in `A`, and "entailed" for `a` in
`A`, when the example was selected and on the quick core.

*Derivation.* By (CE), `(∃U.{a})ᴵ = { x | (x, aᴵ) ∈ Uᴵ }`, which is `Δ` by (T). The axiom gives `Δ ⊆ Aᴵ`, so every
element, `aᴵ` and `bᴵ` among them, is in `A`. ∎

## O2. A key over `U` and an inequality (`w0072`)

Axioms: `HasKey(owl:Thing (owl:topObjectProperty) ())`, `DifferentIndividuals(:a :b)`. Expected: inconsistent (a
proof). Openllet answered consistent, when the example was selected and on the quick core; HermiT answered the same,
so the example is also in group H2.

*Derivation.* As in H2, Lemma 1 of `derivations-218.md` gives `aᴵ = bᴵ` in every model, which
`DifferentIndividuals` forbids (A). ∎ This is argument P1a of `derivations-218.md`; `translation.md`, section 5,
works through the same ontology and its proof.

## O3. At least zero successors in `⊥` (`w0002`)

Axiom: `SubClassOf(:A ObjectMinCardinality(0 :r owl:Nothing))`. Expected: `A` is satisfiable, and `A ⊑ B` is not
entailed (both by models). Openllet answered that `A` is unsatisfiable and that `A ⊑ B` is entailed, when the
example was selected and on the quick core.

*Derivation.* By (CE), `(≥0 r.⊥)ᴵ = { x | #{ y | (x, y) ∈ rᴵ and y ∈ ∅ } ≥ 0 } = Δ`, so the axiom holds in every
interpretation and constrains nothing.

*A model.* `Δ = {1}`, `aᴵ = bᴵ = 1`, `Aᴵ = {1}`, `NAMED = {1}`. `A` is not empty and is not contained in the empty
`B`. ∎

The consistency question of this example is an unscored observation of the quick core (`manifests/observations.ofn`;
README, "The Quick Core: Two Tiers and Counts"). No evidence file settles it, and the ontology is consistent by the
confirmed models printed for its ten other questions. `tools/recount_scored_set.py` checks both for each of the 172
consistency questions of this kind: ten scored tests, each with a printed model, and no proof or model for the
consistency question itself. The ten outputs show that the questions were submitted. The driver submits them only
after a satisfiable consistency result (`evaluate_ontology` in `run_s3.py`, section 8 of `translation.md`).

## O4. At most one successor in `{a}` (`w0011`)

Axiom: `SubClassOf(ObjectMaxCardinality(1 :r ObjectOneOf(:a)) :A)`. Expected: `B ⊑ A`, `⊤ ⊑ A`, and `a` and `b` are
in `A` (all by proofs). Openllet answered all four "not entailed", when the example was selected and on the quick
core.

*Derivation.* For every `x`, the set `{ y | (x, y) ∈ rᴵ and y ∈ {aᴵ} }` is a subset of `{aᴵ}` and has at most one
element. By (CE), `(≤1 r.{a})ᴵ = Δ`, and the axiom gives `Δ ⊆ Aᴵ`. ∎

## O5. Two self restrictions that are disjoint (`w0061`)

Axiom: `DisjointUnion(:A ObjectHasSelf(:r) ObjectHasSelf(ObjectInverseOf(:r)))`. Expected: `A` is unsatisfiable, and
`A ⊑ B` is entailed (both by proofs). Openllet answered that `A` is satisfiable and that `A ⊑ B` is not entailed,
when the example was selected and on the quick core.

*Derivation.* By (CE), `Self(r)ᴵ = { x | (x, x) ∈ rᴵ }`, and by (CE) and (Inv),
`Self(r⁻)ᴵ = { x | (x, x) ∈ (r⁻)ᴵ } = { x | (x, x) ∈ rᴵ }`. The two sets are equal, and (CA) requires them to be
disjoint, so both are empty, and `Aᴵ = ∅ ∪ ∅ = ∅` in every model. An empty class is contained in every class. ∎

The ontology is consistent: `Δ = {1}`, `aᴵ = bᴵ = 1`, `NAMED = {1}`, with `A` and `r` empty, is a model.

## O6. A property below the empty data property (`w0310`)

Axioms: `SubDataPropertyOf(:d owl:bottomDataProperty)`, `DataPropertyAssertion(:d :a "0"^^xsd:integer)`. Expected:
inconsistent (a proof). Openllet answered consistent, when the example was selected and on the quick core.

*Derivation.* By (DP), `dᴰᴾ ⊆ ∅`, and by (A), `(aᴵ, 0) ∈ dᴰᴾ`. ∎

## O8. A self restriction on a reflexive property (`w0023`)

Axioms: `SubClassOf(ObjectHasSelf(:r) :A)`, `ReflexiveObjectProperty(:r)`. Expected: consistent (a model); `B ⊑ A`,
`⊤ ⊑ A`, and `a` and `b` are in `A` (proofs). Openllet answered "inconsistent" when the example was selected and
on all eleven tests of the quick core. On each test the adapter first checks the consistency of the
ontology and, finding it inconsistent, reports that without checking the entailment
(`smallscope.CheckEntailment` in `src/runner`), so these eleven answers are eleven consistency checks.

*Derivation.* By (C), `(x, x) ∈ rᴵ` for every `x`, so by (CE) `Self(r)ᴵ = Δ`, and the first axiom gives
`Δ ⊆ Aᴵ`.

*A model.* `Δ = {1}`, `aᴵ = bᴵ = 1`, `Aᴵ = {1}`, `rᴵ = {(1, 1)}`, `NAMED = {1}`. Both axioms hold, so the ontology is
consistent. In this model `B` is empty, so it also shows that `A ⊑ B`, `⊤ ⊑ B` and `a` and `b` in `B` are not
entailed; with `Bᴵ = {1}` instead, it shows that `B` is satisfiable. ∎

## O9. No data value `0`, and the value `0` (`w1200`)

Axioms: `ClassAssertion(DataMaxCardinality(0 :d DataOneOf("0"^^xsd:integer)) :a)`,
`DataPropertyAssertion(:d :a "0"^^xsd:integer)`. Expected: inconsistent (a proof). Openllet answered consistent,
when the example was selected and on the quick core.

*Derivation.* By (CE-D) and (A), `#{ y | (aᴵ, y) ∈ dᴰᴾ and y ∈ {0} } ≤ 0`, so `(aᴵ, 0) ∉ dᴰᴾ`. The second axiom
gives `(aᴵ, 0) ∈ dᴰᴾ`. ∎

## O10. `⊥R` inside a filler, and `a` related to every element (`w1362`)

Axiom: `SubClassOf(ObjectMaxCardinality(0 :r ObjectHasValue(owl:bottomObjectProperty :a)) ObjectHasValue(ObjectInverseOf(:r) :a))`.
Expected: `A` and `B` are satisfiable, and none of `A ⊑ B`, `B ⊑ A`, `⊤ ⊑ A`, `⊤ ⊑ B` is entailed (all by
models). When the example was selected, Openllet answered that `A` and `B` are unsatisfiable and that `A ⊑ B` and
`B ⊑ A` are entailed; on the quick core it also answered "entailed" for `⊤ ⊑ A` and `⊤ ⊑ B`.

*Derivation.* By (CE) and (T), `(∃⊥R.{a})ᴵ = { x | (x, aᴵ) ∈ ∅ } = ∅`, so by (CE) `(≤0 r.∅)ᴵ = Δ`. By (CE) and
(Inv), `(∃r⁻.{a})ᴵ = { x | (aᴵ, x) ∈ rᴵ }`. The axiom therefore says that `aᴵ` is `r`-related to every element, and
nothing more.

*A model.* `Δ = {1, 2}`, `aᴵ = 1`, `bᴵ = 2`, `rᴵ = {(1, 1), (1, 2)}`, `Aᴵ = {1}`, `Bᴵ = {2}`, `NAMED = {1, 2}`.
The axiom holds, `A` and `B` are not empty, neither contains the other, and neither contains every element. ∎

This example, like the other eight of group O10, is outside OWL 2 DL under the stricter reading of the restriction
on simple roles, because the composite property `⊥R` occurs inside the filler of a number restriction (`grammar.md`,
section 4).

## O11. A chain into a property below `⊥R` (`w1729`)

Axioms: `SubObjectPropertyOf(:r owl:bottomObjectProperty)`,
`SubObjectPropertyOf(ObjectPropertyChain(:s :s) :r)`, `ObjectPropertyAssertion(:s :a :a)`. Expected: inconsistent (a
proof). Openllet answered consistent, when the example was selected and on the quick core. In the first run its log
for this test holds the warning "Cycle detected in the complex subproperty chain involving r"
(`per-test-results/openllet/results.tsv.gz`, column `detail`).

*Derivation.* By (A), `(aᴵ, aᴵ) ∈ sᴵ`. The chain axiom (P), with `y0 = y1 = y2 = aᴵ`, gives `(aᴵ, aᴵ) ∈ rᴵ`, and the
first axiom with (T) gives `rᴵ ⊆ ∅`. ∎

On every test listed above with a mismatch on the quick core, the system gave the same answer in the first run and
in each of its three attempts in the second run.

## Counts

Each number below is recounted from the release's own tables: the group labels `suite:classLabel` of
`manifests/gold-counterexample.ofn` and `manifests/observations.ofn`, `docs/derivations-218.tsv`, and the tables
`per-test-results/second-run/{hermit,openllet,jfact}/tests.tsv.gz`, joined on `test_id`.
`python3 -I tools/groups/recount_groups.py` classifies every minimal example again and recounts the groups.

- **Groups.** The 2,491 minimal examples have 2,708 group memberships in 14 groups (the table above). 2,274 examples
  belong to one group and 217 to two.
- **Examples in two groups.** All 217 are in one H group and one O group: 189 in H2 and O2, and 28 in H1 and O1.
  They are exactly the 217 examples of `derivations-218.tsv`. By label, the other examples are: H1 32, H2 12, H4 21,
  H5 1, O1 968, O2 235, O3 392, O4 227, O5 126, O6 178, O8 47, O9 8, O10 9, O11 18.
- **Scored tests on the 217 examples.** These examples have 267 scored tests: 212 examples have one and five have
  eleven. On 218 of the 267, HermiT, Openllet and JFact 5.0.3 gave the same answer in the first run, the evidence
  contradicts it, and each system repeated it in each of its three attempts in the second run; these are the tests
  of `derivations-218.tsv`, at least one on every example. On the other 49, all three gave the expected answer in
  the first run.

## An answer that depended on reusing a reasoner (`w0001`, group H5)

HermiT 1.4.5.519, run through the OWL API 5.1.20 as in `src/runner`, gave different answers on `w0001` depending on
how it was run. The release holds the per-test runs of HermiT (`per-test-results/hermit/` and
`per-test-results/second-run/hermit/`). The other runs described below were made for this observation only, and
their records are not part of the release.

- **One reasoner instance for all questions.** The driver `smallscope.Scope` (`src/runner`), which made the answers
  from which the minimal examples were selected, creates one reasoner per ontology, checks consistency and then
  checks the ten other questions in turn on the same instance. On `w0001` HermiT answered "entailed" for `B ⊑ A`
  and `⊤ ⊑ A`, and "not entailed" for `A(a)` and `A(b)`, in each of three runs. The runner's `--reasoner hermit`
  mode (README, "Optional Bundled OWL API Runner") also creates one reasoner per ontology and runs its tests in
  turn; in each of three runs, it recorded `ce-w0001-a_in_A` and `ce-w0001-b_in_A` as "not_entailed" and the nine other tests of
  `w0001` as expected.
- **The same instance run twice.** With `-Dsmallscope.twice=true`, `smallscope.Scope` checks the ten questions a
  second time on the same instance. The second time, HermiT answered "entailed" for `A(a)` and `A(b)`.
- **A fresh instance for each question.** Through the release's Java adapter, which starts one Java process per test
  with the driver `smallscope.CheckEntailment`, HermiT answered "entailed" for `A(a)` and `A(b)`, in each of three
  runs. The first run of the per-test results was made in this way, and there HermiT matches all eleven tests of
  `w0001`; since it matched, the second run did not repeat them. The first run's four repeats on selected
  ontologies (`per-test-results/hermit/repeats/`, which include `w0001`) also record "entailed" for `A(a)` and
  `A(b)`.

Two other minimal examples run in the same ways, `w0003` and `w0005`, gave the same answers in every mode. The
cause was not examined. The per-test results of the release are made with one process per test, so that no answer
depends on the questions checked before it.
