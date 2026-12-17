# Questions without finite witnesses

The suite gives an expected answer only with printed evidence: a prover's refutation for "inconsistent" or
"entailed", and a finite model, checked by an evaluator against the OWL text, for "consistent", "satisfiable" or
"not entailed". In the complete tier 120 questions on 84 ontologies got neither (its record's `undecided.tsv`), and
13 more in the quick core's two tiers, the coverage tier and the minimal examples (named "triple set" and "minimal
disagreements" in the file names, see the names table in the README), among the unscored observations of `manifests/observations.ofn`. The complete
tier's 840 questions without an expected answer are these 120 and the 720 further questions of the 72 ontologies
whose consistency is undecided, which were not put to the prover (Section 8). This document shows why no such
evidence can exist for any of them, gives each its expected answer with an argument a reader can check by hand
against the OWL 2 Direct Semantics (the paper calls these arguments hand proofs), and states what the record's prover output adds. The table
`questions-without-finite-witnesses.tsv` lists every ontology concerned with its group and the expected answers to
all eleven questions; `build_questions_table.py` rebuilds it from the dataset record and the quick core's manifests:

    python3 -I docs/build_questions_table.py <dataset record folder> manifests docs/questions-without-finite-witnesses.tsv

(from the repository's root; `manifests` is the quick core's folder).

## 1. What these questions are

**Finite** means that the object domain is finite. Every interpretation here has the standard data domain of the
OWL 2 datatype map, which is infinite; a model's size counts its objects only.

Among the questions put to the prover, the undecided ones are exactly those whose answer over all models differs
from their answer over finite models. The answer each of them needs has **no finite witness**:

- **81 consistency questions** (72 in the complete tier, 7 minimal examples, 2 in the coverage tier). The ontology is
  consistent, but every model of it is infinite. Expected answer: **consistent**.
- **52 entailment questions** (48 on 12 ontologies of the complete tier, 4 on one ontology of the coverage tier). These ontologies
  have finite models, and every finite model satisfies the conclusion; only an infinite model refutes it. Expected
  answer: **not entailed**.

A refutation cannot exist for these answers (they are "consistent" and "not entailed"), and a finite model or
countermodel cannot exist either, so the suite's printed evidence cannot reach them, whatever time or memory a prover
is given. OWL 2 DL is decidable, and a reasoner must give these answers. What is missing is only a finite object to
print; a finite *description* of an infinite model, as given below, is possible.

The ontologies fall into six groups. **G1, G2** (72 complete-tier ontologies, and 7 minimal examples, each equal
to one of them axiom for axiom) and **G3** (12 complete-tier ontologies); **G4, G5, G6** are one ontology of the
coverage tier each.

| Group | Ontologies | Questions | Expected | No finite witness because | Infinite model or countermodel |
|---|---:|---:|---|---|---|
| G1 | 56 | 56 consistency | consistent | at least two in, at most one out (functionality axiom) | binary tree |
| G2 | 16 + 7 minimal examples | 23 consistency | consistent | at least two in from sources that each have at most one out (filler) | binary tree |
| G3 | 12, with finite models | 48: B⊑A, ⊤⊑A, A(a), A(b) | not entailed | every finite model makes r a bijection, so A holds everywhere | a backward chain |
| G4 | c0067, with finite models | 4: B⊑A, ⊤⊑A, A(a), A(b) | not entailed | the same, over two steps | a loop with a ray |
| G5 | c2426 | consistency | consistent | at least three out, at most two in | ternary tree |
| G6 | c0381 | consistency | consistent | finitely at most one r-loop, two needed | two loops with rays |

The 94 entries are 84 complete-tier ontologies, 7 minimal examples and 3 coverage-tier ontologies, with 87 distinct sets
of logical axioms and 133 questions (126 distinct ontology–question pairs).

## 2. Definitions and the semantics used

References are to the OWL 2 Direct Semantics (W3C Recommendation, Second Edition, 11 December 2012), "DS" below.

- `U` is `owl:topObjectProperty`, `⊥D` is `owl:bottomDataProperty`, `Δ` the object domain of an interpretation `I`.
- `succ_R(x) = {y : (x,y) ∈ Rᴵ}` and `pred_R(x) = {y : (y,x) ∈ Rᴵ}`.
- **(U)** DS §2.2: `Uᴵ = Δ × Δ`, `⊥Dᴵ = ∅`.
- **(INV)** DS §2.2.1, Table 1: `ObjectInverseOf(R)` is interpreted as the converse of `Rᴵ`.
- **(CE)** DS §2.2.3, Table 4: `ObjectSomeValuesFrom`, `ObjectMinCardinality`, `ObjectMaxCardinality`,
  `ObjectExactCardinality` count the distinct `R`-successors in the filler; `ObjectHasValue(R a)` is the set of
  objects with an `R`-edge to `aᴵ`; `ObjectHasSelf(R) = {x : (x,x) ∈ Rᴵ}`; `DataHasValue(d v)` is the set of objects
  with a `d`-edge to the data value `v`.
- **(OP)** DS §2.3.2, Table 6: `ObjectPropertyDomain(R C)`: `(x,y) ∈ Rᴵ ⇒ x ∈ Cᴵ`; `ObjectPropertyRange(R C)`:
  `(x,y) ∈ Rᴵ ⇒ y ∈ Cᴵ`; `FunctionalObjectProperty(R)`: `|succ_R(x)| ≤ 1`;
  `InverseFunctionalObjectProperty(R)`: `|pred_R(x)| ≤ 1`.
- Data property axioms: DS Table 7. Keys: Table 9. Assertions: Table 10. Models, consistency and entailment:
  DS §§2.4–2.5.

**The three readings of the DS the arguments use.**
- **(R1) The object domain is non-empty** (DS §2.2).
- **(R2) `U` relates every pair of objects** (DS §2.2).
- **(R3) Two individual names may denote the same object** (DS §2.2 maps each name to some object and asks for no
  distinctness). The models below often let `a` and `b` denote one object for brevity; none of the ontologies says
  `a ≠ b`, and each model can be changed to give them distinct objects (noted per group).

In the models, objects are abstract nodes (words, `uᵢ`, `eₖ`, named nodes), never numbers: the object and data
domains are disjoint (DS §2.2). The numbers `0` and `1` on `d`-edges are integer data values. The key semantics
(Table 9) uses the set `NAMED`; the models take it to be exactly the objects that `a` and `b` denote.

**Lemma 0.** `ObjectPropertyDomain(U C)` and `ObjectPropertyRange(U C)` each hold iff `Cᴵ = Δ`. *Proof.* By (U),
(R1) and (OP): every `x ∈ Δ` is the first and the second component of `(x,x) ∈ Uᴵ`. ∎
**Lemma 0'.** `ObjectHasValue(U a)ᴵ = Δ`: every `x` has `(x, aᴵ) ∈ Uᴵ` by (R2). ∎
**Counting.** For a finite relation `E`: `Σ_x |succ_E(x)| = |E| = Σ_x |pred_E(x)|`. ∎

## 3. G1 and G2: consistent, every model infinite

**Shapes.** One axiom `ObjectPropertyDomain(U X)` or `ObjectPropertyRange(U X)`; by Lemma 0, `X` holds of every
object. `X` asks for at least two (`ObjectMinCardinality(2 …)`) or exactly two (`ObjectExactCardinality(2 …)`)
r-predecessors in a filler `F` (written with `ObjectInverseOf(:r)`), or, in the mirror image, r-successors.

- **G1** (56 ontologies): with `FunctionalObjectProperty(:r)` for predecessors, or
  `InverseFunctionalObjectProperty(:r)` for successors. `F` is one of `owl:Thing`, `:A`, `ObjectHasValue(:s :a)`,
  `ObjectHasValue(owl:topObjectProperty :a)`, `ObjectHasSelf(:s)`, `DataHasValue(:d "0"^^xsd:integer)`,
  `DataHasValue(:d "1"^^xsd:integer)`: 7 fillers × {at least, exactly} × {domain, range} × {predecessors,
  successors}.
- **G2** (16 ontologies, one axiom each, and the 7 minimal examples equal to 7 of them): predecessors only, no
  functionality axiom; `F` is `ObjectMaxCardinality(1 :r Y)` or `ObjectExactCardinality(1 :r Y)` with `Y`
  `owl:Thing` or `ObjectHasValue(owl:topObjectProperty :a)`, so `Yᴵ = Δ` (Lemma 0'): 4 fillers × {at least, exactly}
  × {domain, range}.

**No finite model, G1.** Let `Δ` be finite with `n ≥ 1` objects. Every object has at least two r-predecessors, so
`|rᴵ| = Σ_x |pred_r(x)| ≥ 2n`; by functionality every object has at most one r-successor, so
`|rᴵ| = Σ_x |succ_r(x)| ≤ n`. Then `2n ≤ n`, false. For successors exchange the two directions. ∎

**No finite model, G2.** Let `P` be the objects with at most one r-successor (as `Yᴵ = Δ`, these are the objects in
`ObjectMaxCardinality(1 :r Y)`; `ObjectExactCardinality(1 :r Y)` is a subset). Count only the edges from `P`:
`E = {(p,x) ∈ rᴵ : p ∈ P}`. Every object has at least two r-predecessors in `F ⊆ P`, so `|E| ≥ 2n`; every `p ∈ P` has
at most one r-successor, so `|E| ≤ |P| ≤ n`. Then `2n ≤ n`, false. ∎ (The axiom does not bound all r-edges: an
object outside `P` may have many successors. The count must be restricted to `P`.)

**The infinite model `T₂`.** `Δ` is the set of finite words over `{0,1}`, the empty word `ε` included. For
predecessors, `rᴵ = {(wc, w) : w a word, c ∈ {0,1}}`: every word `w` has exactly the two r-predecessors `w0` and `w1`,
every non-empty word exactly one r-successor, and `ε` none. For successors take the converse. Further `aᴵ = bᴵ = ε`
(or `bᴵ = 0`, the one-letter word), `Aᴵ = Bᴵ = Δ`, `sᴵ = Δ × {ε}`, except `sᴵ = {(w,w)}` for the filler
`ObjectHasSelf(:s)`; `dᴵ = Δ × {0}` for the filler with `"0"`, `Δ × {1}` for `"1"`, and empty otherwise.

*Check.* Functionality (or inverse functionality): each word has at most one r-successor (predecessor). ✓ The `U`
axiom: each `w` has exactly two r-predecessors `w0 ≠ w1` and no third, so "at least two in `F`" and "exactly two
in `F`" both hold once both are in `F`:
- `owl:Thing`, `:A` (`Aᴵ = Δ`), `ObjectHasValue(U a)` (Lemma 0'): every object. ✓
- `ObjectHasValue(:s :a)`: `(w0, ε), (w1, ε) ∈ sᴵ` and `aᴵ = ε`. ✓ `ObjectHasSelf(:s)`: `(w0,w0), (w1,w1) ∈ sᴵ`. ✓
- `DataHasValue(:d "0")`: `(w0, 0), (w1, 0) ∈ dᴵ`; likewise for `"1"`. ✓
- G2's four fillers: `w0` and `w1` are non-empty words with exactly one r-successor, `w`, which is in `Yᴵ = Δ`. ✓
No other axiom occurs. `T₂` is a model; the ontology is consistent. ∎

## 4. G3: not entailed, though every finite model entails it

**Shapes** (12 ontologies). `ObjectPropertyDomain(U X)` or `ObjectPropertyRange(U X)` with `X` one of
`ObjectSomeValuesFrom(ObjectInverseOf(:r) :A)`, `ObjectMinCardinality(1 ObjectInverseOf(:r) :A)`,
`ObjectExactCardinality(1 ObjectInverseOf(:r) :A)` and `FunctionalObjectProperty(:r)`; or the mirror image with
`:r` in place of `ObjectInverseOf(:r)` and `InverseFunctionalObjectProperty(:r)`. The undecided questions are
`B ⊑ A`, `⊤ ⊑ A`, `A(a)` and `A(b)`.

These ontologies have finite models: one object `x` with `rᴵ = {(x,x)}`, `Aᴵ = {x}`, `aᴵ = bᴵ = x` and `B`, `s`, `d`
empty is one. It satisfies all four conclusions, as every finite model does:

**Every finite model has `Aᴵ = Δ`** (predecessor form). By functionality each object has at most one r-successor;
by the `U` axiom at least one r-predecessor. So `n ≤ Σ_x |pred_r(x)| = |rᴵ| = Σ_x |succ_r(x)| ≤ n`, and every object
has exactly one r-successor and exactly one r-predecessor. Take any `y`: its successor's only r-predecessor is `y`,
and that successor has an r-predecessor in `A`, so `y ∈ Aᴵ`. Successor form: exchange the directions. ∎

**Infinite countermodel `Z`.** `Δ = {u₀, u₋₁, u₋₂, …}`, distinct abstract objects indexed by the integers `i ≤ 0`;
`rᴵ = {(uᵢ, uᵢ₊₁) : i < 0}`; `Aᴵ = {uᵢ : i < 0}`; `Bᴵ = {u₀}`; `aᴵ = bᴵ = u₀`; `s`, `d` empty. *Check.* Each `uᵢ`
with `i < 0` has the one r-successor `uᵢ₊₁`, and `u₀` has none ✓; each `uᵢ` has exactly one r-predecessor, `uᵢ₋₁`,
which is in `A`, so the existential, "at least one" and "exactly one" forms hold ✓. *Refutations:* `u₀ ∈ Bᴵ`,
`u₀ ∉ Aᴵ`, `aᴵ = bᴵ = u₀`. Successor form: `rᴵ = {(uᵢ₊₁, uᵢ) : i < 0}`. For distinct names, take two copies of `Z`
(`U` relates the objects of both) and let `a` and `b` denote the two `u₀`. ∎

These twelve are instances of the pattern of Example 2 of Gaggl, Rudolph and Schweizer [3]: the TBox
`{⊤ ⊑ ∃r.B, ⊤ ⊑ ≤1 r⁻.⊤}`, under which `⊤ ⊑ B` holds in all finite models but is not entailed. The complete tier
contains twelve instances; it did not find the pattern.

## 5. G4: c0067, not entailed

**Axioms** (from `manifests/gold-coverage.ofn`):
1. `SubClassOf(ObjectAllValuesFrom(:r DataHasValue(owl:bottomDataProperty "0"^^xsd:integer)) :B)`
2. `EquivalentObjectProperties(:s ObjectInverseOf(:r))`
3. `ObjectPropertyDomain(owl:topObjectProperty ObjectMinCardinality(1 ObjectInverseOf(:s) ObjectSomeValuesFrom(:r :A)))`
4. `ObjectPropertyRange(:r ObjectAllValuesFrom(owl:topObjectProperty ObjectExactCardinality(0 :s DataHasValue(:d "1"^^xsd:integer))))`
5. `ObjectPropertyRange(ObjectInverseOf(:s) ObjectAllValuesFrom(owl:topObjectProperty ObjectExactCardinality(1 :s owl:Thing)))`
6. `HasKey(ObjectSomeValuesFrom(ObjectInverseOf(:s) ObjectExactCardinality(0 :r DataHasValue(:d "0"^^xsd:integer))) (owl:topObjectProperty) (:d))`

Undecided: `B ⊑ A`, `⊤ ⊑ A`, `A(a)`, `A(b)`.

**Reading.** By 2, `sᴵ` is the converse of `rᴵ`, so the inverse of `s` is `r`. By 3 and Lemma 0, every object has an
r-successor that has an r-successor in `A`; so `rᴵ` is non-empty. By 5, every object in the range of `r`, and there is
one, is in `∀U.(=1 s.⊤)`: every object has exactly one s-successor, i.e. exactly one r-predecessor.

c0067 has finite models: one object `x` with `rᴵ = sᴵ = {(x,x)}`, `Aᴵ = {x}`, `aᴵ = bᴵ = x`, `B` and `d` empty.
**Every finite model has `Aᴵ = Δ`**: exactly one r-predecessor each gives `|rᴵ| = n`; at least one r-successor each
gives `|rᴵ| ≥ n` with equality only if each has exactly one; so `r` is a bijection `f`, axiom 3 says `f(f(x)) ∈ Aᴵ`
for every `x`, and `f∘f` is onto. ∎

**Infinite countermodel.** `Δ = {o, e₀, e₁, …}`; `rᴵ = {(o,o), (o,e₀)} ∪ {(eₖ, eₖ₊₁) : k ≥ 0}`; `sᴵ` its converse;
`Aᴵ = Δ \ {e₀}`; `Bᴵ = {e₀}`; `aᴵ = bᴵ = e₀`; `dᴵ = ∅`. *Check.* Exactly one r-predecessor each (`o ← o`, `e₀ ← o`,
`eₖ₊₁ ← eₖ`) ✓ (5, and 2 by construction). Axiom 3: `o → o → o ∈ A`, `eₖ → eₖ₊₁ → eₖ₊₂ ∈ A` ✓. Axiom 1:
`⊥Dᴵ = ∅`, so its antecedent is the set of objects without r-successor, empty here ✓. Axiom 4: `dᴵ = ∅` ✓. Axiom 6:
a key applies only to objects sharing a value of each of its data properties; `dᴵ = ∅`, so it never applies ✓.
*Refutations:* `e₀ ∈ Bᴵ \ Aᴵ`, `aᴵ = bᴵ = e₀ ∉ Aᴵ`. (Distinct names: two copies, as for `Z`.) ∎

## 6. G5: c2426, consistent, every model infinite

**Axioms:**
1. `EquivalentClasses(DataHasValue(owl:bottomDataProperty "1"^^xsd:integer) ObjectMaxCardinality(2 :s ObjectHasSelf(ObjectInverseOf(:r))))`
2. `SubObjectPropertyOf(ObjectPropertyChain(ObjectInverseOf(:r) ObjectInverseOf(:r)) owl:topObjectProperty)`
3. `ObjectPropertyDomain(owl:topObjectProperty ObjectMaxCardinality(2 ObjectInverseOf(:s) ObjectAllValuesFrom(:s ObjectHasValue(owl:topObjectProperty :b))))`
4. `EquivalentDataProperties(:d owl:bottomDataProperty)`
5. `NegativeObjectPropertyAssertion(:s :b :a)`

**Reading.** The left class of 1 is empty, so every object has at least three s-successors with an r-loop. By
Lemma 0' the filler of 3 is `∀s.Δ = Δ`, so every object has at most two s-predecessors. **No finite model:**
`|sᴵ| ≥ 3n` and `|sᴵ| ≤ 2n`. ∎
**Model `T₃`.** `Δ` the words over `{0,1,2}`; `sᴵ = {(w, wc)}`; `rᴵ = {(w,w)}`; `dᴵ = ∅`; `aᴵ = bᴵ = ε` (or
`bᴵ = 0`); `A`, `B` arbitrary. *Check:* three s-successors each, all with an r-loop, so the right class of 1 is
empty like the left ✓; 2 holds of any relation ✓; at most one s-predecessor ✓; `d` empty ✓; `(bᴵ, aᴵ) ∉ sᴵ` ✓. ∎

## 7. G6: c0381, consistent, every model infinite

**Axioms:**
1. `SubClassOf(ObjectAllValuesFrom(:r ObjectHasSelf(:r)) ObjectHasValue(:r :a))`
2. `FunctionalObjectProperty(ObjectInverseOf(:r))`
3. `EquivalentDataProperties(:d owl:bottomDataProperty)`
4. `DataPropertyRange(:d DataIntersectionOf(DataOneOf("0"^^xsd:integer) xsd:integer))`
5. `ClassAssertion(ObjectMinCardinality(1 :r ObjectExactCardinality(2 :s ObjectHasSelf(:r))) :a)`

**No finite model.** (i) Every object has an r-successor: one without is in the antecedent of 1 and then has the
r-successor `aᴵ`. (ii) By 2, at most one r-predecessor each. Finite: `n ≤ |rᴵ| ≤ n`, so every object has exactly one
r-successor. (iii) An object `l` with an r-loop has `l` as its only r-successor, so it is in the antecedent of 1, so
`(l, aᴵ) ∈ rᴵ` and `l = aᴵ`: at most one object has an r-loop. (iv) By 5, some object has exactly two distinct
s-successors with an r-loop. Contradiction. ∎
**Infinite model.** `Δ = {α, λ, y, y₁, y₂, …, z₁, z₂, …}`; `aᴵ = α`, `bᴵ = α` (or `λ`);
`rᴵ = {(α,α), (α,y), (λ,λ), (λ,z₁), (y,y₁)} ∪ {(yₖ,yₖ₊₁), (zₖ,zₖ₊₁) : k ≥ 1}`; `sᴵ = {(y,α), (y,λ)}`; `dᴵ = ∅`;
`A`, `B` arbitrary. *Check:* the objects with an r-loop are `α` and `λ`; each object has at most one r-predecessor ✓
(2); every object has an r-successor without a loop, so the antecedent of 1 is empty ✓; `α` has the r-successor `y`,
whose s-successors are exactly `α ≠ λ`, both with a loop ✓ (5); `d` empty ✓ (3, 4). ∎

## 8. The answers to all eleven questions

The complete tier asked the ten other questions only when consistency was settled, so on the 72 ontologies of G1 and
G2 (720 questions) and on the nine such quick-core ontologies (90) they were never asked. The models above answer
them: in each, `A` and `B` may be `Δ` (both satisfiable). For the eight inclusions and memberships, where the
ontology does not mention `A`, take `Aᴵ = Bᴵ = ∅` (refutes `⊤⊑A`, `⊤⊑B` and the four memberships), `Aᴵ = Δ, Bᴵ = ∅`
(refutes `A⊑B`) and the reverse (`B⊑A`). With the filler `:A` in `T₂`, the root `ε` is nobody's predecessor
(successor form: nobody's successor), so `Aᴵ = Δ \ {ε}`, `Bᴵ = {ε}`, `aᴵ = bᴵ = ε` refutes `A⊑B`, `B⊑A`, `⊤⊑A`,
`⊤⊑B`, `A(a)`, `A(b)`, and `Bᴵ = ∅` refutes `B(a)`, `B(b)`. Each of these interpretations is still a model: `B` occurs
in no axiom of these ontologies, and `A` occurs only as the filler `:A`, whose axiom needs every r-predecessor
(successor form: r-successor) of an object to be in `A`; that holds for `Aᴵ = Δ` and for `Aᴵ = Δ \ {ε}`, since every
r-predecessor (r-successor) is a non-empty word. The ontologies with this filler name no individual, so placing `a`
and `b` at `ε` changes nothing they constrain. The G3 ontologies' seven other answers are settled in the record by
finite models; G4's by the quick core's scored tests.

So **every ontology of the table has the same expected answers**: consistent; `A` and `B` satisfiable; none of
`A⊑B`, `B⊑A`, `⊤⊑A`, `⊤⊑B`, `A(a)`, `B(a)`, `A(b)`, `B(b)` entailed. Over finite models, by contrast, the 72 have no
model at all, so every one of their eleven answers is reversed: on the full grid of eleven questions, 840 answers of
the complete tier differ (72 × 11 + 12 × 4), of which 120 were asked.

## 9. The census and its scope

**Claim.** Among the 2,761,335 representatives of the complete tier, provided the record's proofs and confirmed
models are correct:
- the consistent representatives without a finite model are exactly the 72 of G1 and G2;
- the representatives on which one of the eleven questions has a different answer over finite models than over all
  models are exactly the 84 of G1, G2 and G3. Equivalently, every representative outside these 84 either has an
  inconsistency proof or has all eleven answers settled by proofs or confirmed finite models.

**Proof.** In the record every question put to the prover is a proof (618,825), a finite model confirmed by the
evaluator (24,127,502), a consistency question closed by a confirmed model of another question of the same ontology
(53,848), or undecided (120); there is no other category. A confirmed model of any question about an ontology is a
finite model of that ontology. The consistency questions split into 557,367 proofs, 2,150,048 confirmed models,
53,848 closures and the 72 undecided. So a consistent representative outside the 72 has a finite model. On every
representative outside the 84, each asked question has a proof, which holds in all models and so in all finite ones,
or a finite (counter)model, which shows the answer over both; and the questions not asked follow from a proof of
inconsistency, after which every conclusion holds over both. Conversely the 72 have no finite model (§3) and the 12
differ on four questions each (§4). ∎

**What it rests on.** Every proof in the record is correct for the OWL ontology (the prover's refutation and the
translation's direction "a refutation carries over to OWL"); every confirmed model is a finite model of the OWL
ontology; and the record's question tables are complete. If a proof of inconsistency were wrong, a consistent
ontology with only infinite models could be missing from the first list.

**Scope.** The claim is about the eleven questions and the enumeration's representatives (one per symmetry orbit;
the full set of 22,070,786 ontologies before the reduction contains more members of the same 84 orbits). It is not a
census of the finite model property beyond the eleven questions: ontology **688876**
(`ObjectPropertyDomain(owl:topObjectProperty ObjectSomeValuesFrom(ObjectInverseOf(:r) owl:Thing))`,
`FunctionalObjectProperty(:r)`), outside the 84, entails `⊤ ⊑ ∃r.⊤` over finite models but not over all models
(an infinite backward chain refutes it); that conclusion is not among the eleven questions.

## 10. Both readings of the global restrictions

The suite checks that the property a number or self restriction counts directly is simple, not the properties inside
its filler. Every property counted directly, tested for self, or declared (inverse-)functional in these ontologies
is simple. On the stricter reading of the Structural Specification §11.2, under which the composite `U` may not occur
anywhere inside such a restriction's filler either, 24 of the 94 entries are outside OWL 2 DL:

- G1 with the filler `ObjectHasValue(owl:topObjectProperty :a)`: 689176, 689178, 693659, 693661, 710385, 710387,
  714868, 714870;
- G2 with `U` inside the nested filler: 83657, 83659, 83695, 83697, 142710, 142712, 142748, 142750 and the seven
  minimal examples equal to seven of them (w2103, w2141, w2144, w2158, w2162, w2179, w2188);
- G5, c2426 (axiom 3).

The chain axiom of c2426 has `U` as its head, which §11.2 allows; c0067 has `U` only in a key and in `∀U` around a
count on `s`. **On the stricter reading, 56 of the 72 consistency-only ontologies, 68 of the 84 complete-tier
ontologies, 70 of the 94 entries and 109 of the 133 questions remain.** The arguments hold on either reading. The
column `owl2dl_stricter_reading` of the table marks each entry.

## 11. What the record's prover output shows

On 112 of the 120 complete-tier questions, Vampire 5.1.2 in its default mode ended with `SZS status Satisfiable` and
printed a complete saturated clause set (`SZS output start Saturation` … `SZS output end Saturation`, 5 to 74
clauses) in pass 1 and again in pass 3. The sets are in the dataset record's evidence archives, in the question's
prover output (`problems/scope_<index>/<NN>_<question>.pass1.out` and `.pass3.out`, the part before `=== FMB ===`).
The eight questions without one are the consistency questions of 80102, 80140, 83659, 83697, 139155, 139193, 142712
and 142750, all G2 with "exactly two"; there the prover ended with `SZS status GaveUp` (four of them in pass 1) or with no
status, and printed no saturation.

A saturated set under a complete strategy shows that the translated problem is satisfiable [2]; it is the only
witness the prover gives, nothing in the suite checks it independently, and it says nothing about the translation.
It is therefore much weaker evidence than a confirmed finite model, and the expected answers here rest on the
written arguments above. For ontology 688899 (`ObjectPropertyDomain(owl:topObjectProperty ObjectMinCardinality(2
ObjectInverseOf(:r) owl:Thing))`, `FunctionalObjectProperty(:r)`) the saturated set has six clauses:

    p_r(sK0(X0),X0).   p_r(sK1(X0),X0).   sK0(X0) != sK1(X0).
    ~p_r(X0,X2) | ~p_r(X0,X1) | X1 = X2.   ~p_r(sK0(X0),X1) | X0 = X1.   ~p_r(sK1(X0),X1) | X0 = X1.

Its term model, with `sK0` and `sK1` read as "append 0" and "append 1", is the tree `T₂` of §3.

A later run put the translated problems of all 133 questions to Vampire 5.1.2 in the same default mode and to E
3.5.14 (`--satauto-schedule=1 --print-saturated`), one hour per problem ([`evidence/saturation/`](../evidence/saturation/README.md)).
The 133 questions are 126 distinct ontology–question pairs (§1): the ontologies of the 7 minimal examples equal
complete-tier entries (column `equals`). Their translations are 94 distinct problem files: the translation maps 32
further pairs onto the file of another pair, for example 83659 (filler `ObjectHasValue(owl:topObjectProperty :a)`)
onto 80102 (filler `owl:Thing`). Each distinct file ran once; for each of the other 39 questions the run's
`same-as.tsv` names the file that ran.

- **E** ended with `SZS status Satisfiable` and a saturated set, no clause left unprocessed, on all 94 problems: all
  133 questions, all 120 of the complete tier. 90 problems ended in under a second, the other four in 1,085 to
  2,146 s.
- **Vampire** did so on 90 problems: 121 of the 133 questions and 112 of the 120, the same 112 as above. The other
  four are the problems of 80102, 80140, 139155 and 139193, whose files are also those of 83659, 83697, 142712, 142750
  and of the minimal examples w2158, w2188, w2141, w2179. There Vampire reached the memory limit we set for it, 3,600 MB
  per process with eight problems at once, and reached it again when run alone with 14,000 MB, after 1,731 to 3,388 s.
- No prover reported a proof or an unsatisfiable problem.

E's `Satisfiable` rests on the same condition as Vampire's: a complete strategy that deleted no clause. E checks this
itself and otherwise prints `GaveUp` (its documentation `DOC/eprover.tex` and `PROVER/eprover.c` at the built
commit). On the stricter reading of §10, E saturated 109 of the 109 questions and Vampire 105 (complete tier: 104 and
100 of 104). `tools/recount_saturation.py` recounts every number of this section from the run's outputs.

## 12. What reasoners answered

<!-- PLACE FOR REASONERS' ANSWERS: filled only from the run of all systems under the protocol of the paper's
     seven-reasoner evaluation (each question three times, alone); counts on both readings of §10; no cause. -->

## 13. Literature

The loss of the finite model property with functional restrictions and inverse roles is stated by Horrocks, Sattler
and Tobies [1]: "the logic no longer has the finite model property. This means that there are concepts that are
satisfiable but for which there exists no finite model" (§3.4). Motik, Shearer and Horrocks [4] give the standard
example of a knowledge base "satisfied only in infinite models", `A ⊑ ∃R.A`, `⊤ ⊑ ≤1 R⁻.⊤`, `(¬A ⊓ ∃R.A)(a)`.
Gaggl, Rudolph and Schweizer [3], Example 2, show the G3 pattern. Kovács and Voronkov [2] state what a saturated
set shows: "If a complete strategy is used and VAMPIRE builds a saturated set, then the input set of formulas is
satisfiable. … the only witness for satisfiability in this case is the saturated set."

1. I. Horrocks, U. Sattler, S. Tobies. Practical Reasoning for Very Expressive Description Logics. Logic Journal of
   the IGPL 8(3):239–264, 2000. doi:10.1093/jigpal/8.3.239
2. L. Kovács, A. Voronkov. First-Order Theorem Proving and Vampire. CAV 2013, LNCS 8044, pp. 1–35.
   doi:10.1007/978-3-642-39799-8_1
3. S. A. Gaggl, S. Rudolph, L. Schweizer. Fixed-Domain Reasoning for Description Logics. ECAI 2016, Frontiers in
   Artificial Intelligence and Applications, IOS Press, pp. 819–827. doi:10.3233/978-1-61499-672-9-819
4. B. Motik, R. Shearer, I. Horrocks. Hypertableau Reasoning for Description Logics. Journal of Artificial
   Intelligence Research 36:165–228, 2009. doi:10.1613/jair.2811
