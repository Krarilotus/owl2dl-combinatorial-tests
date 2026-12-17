# The first-order translation

Every expected answer that the prover settles rests on one translation: the ontology and a question are written as
a first-order problem, Vampire 5.1.2 is run on it, and a refutation or a finite model of the problem answers the
question. This page states that translation, shows that its treatment of keys leaves every answer unchanged, works
through one example, and says which outputs of the prover count as evidence and in which passes the prover was run.

The translation is `src/translator/owl_to_tptp.py` (`python3 src/translator/owl_to_tptp.py ONTOLOGY QUESTION`
prints the problem). The dataset record has the copy that made the complete tier's problems,
`code/procedure/jobs/s3/owl_to_tptp.py` in `code.tar.gz`; it differs from this file only in its documentation
string. The README's symbol legend explains the names that the problems use. The data values have a page of their
own, `data-values-argument.md`, which this page does not repeat.

OWL 2 documents are cited by section, as in the other pages here: the Direct Semantics ("DS") and the Structural
Specification ("SS"), W3C Recommendations, Second Edition, 11 December 2012.

## 1. Two dialects and their sorts

The problems are written in TPTP, the input language of first-order provers.

- **FOF**, untyped first-order formulas, for an ontology without data: no data property, data range, datatype
  definition or literal occurs in its axioms. The variables range over one domain, the object domain, which is
  non-empty as DS §2.2 requires.
- **TFF0**, first-order formulas with simple types, for every other ontology. Two sorts, `obj` and `dat`, stand for
  the object domain and the data domain; they are disjoint and non-empty (DS §2.2). Every predicate and constant is
  declared with its sort.

The declaration of `:d`, which every ontology of the suite has, does not by itself make a problem typed.

## 2. Names, inverses, and the universal and empty properties

| OWL | First-order | Sort in TFF0 |
|---|---|---|
| class `:A` | unary predicate `c_A` | `obj > $o` |
| object property `:r` | binary predicate `p_r` | `(obj * obj) > $o` |
| data property `:d` | binary predicate `dp_d` | `(obj * dat) > $o` |
| individual `:a` | constant `i_a` | `obj` |
| `owl:Thing`, `owl:Nothing` | `$true`, `$false` | |
| `owl:topObjectProperty`, `owl:bottomObjectProperty` at any pair | `$true`, `$false` | |
| `owl:topDataProperty`, `owl:bottomDataProperty` at any pair | `$true`, `$false` | |

Individuals are constants that may denote the same element. DS §2.2 assigns each individual an element of the
object domain and does not require different individuals to receive different elements, so the translation adds no
inequality between them; `DifferentIndividuals` adds one.

**Inverses.** `ObjectInverseOf(R)` at the pair `(x, y)` is translated as `R` at `(y, x)`
(`TptpEmitter.trans_op`), which is DS §2.2.1, Table 1. `ObjectHasSelf(ObjectInverseOf(:r))` is therefore
`p_r(x, x)`, the same formula as `ObjectHasSelf(:r)`, and `InverseObjectProperties(ObjectInverseOf(:r) :s)` becomes
`![x,y] : (p_r(y,x) <=> p_s(y,x))`.

**The universal and empty properties.** DS §2.2 interprets `owl:topObjectProperty` as all pairs of objects and
`owl:bottomObjectProperty` as the empty set, and the data properties likewise over pairs of an object and a data
value. Writing them as `$true` and `$false` at every pair of the right sorts says exactly this.

## 3. Class expressions and axioms

For a class expression `C` and a variable `x`, the translation `C(x)` is a formula in which no variable other than
`x` is free; `x` itself may not occur, as in `$true` for `owl:Thing` or for a minimum of zero. In the table, `R`
is an object property expression translated as in section 2, `y`, `y1`, ... are fresh variables of the object sort
and `v`, `v1`, ... of the data sort.

| Class expression | `C(x)` |
|---|---|
| `ObjectIntersectionOf(C1 C2)`, `ObjectUnionOf(C1 C2)`, `ObjectComplementOf(C)` | `C1(x) & C2(x)`, `C1(x) \| C2(x)`, `~C(x)` |
| `ObjectOneOf(:a :b)` | `x = i_a \| x = i_b` |
| `ObjectSomeValuesFrom(R C)`, `ObjectAllValuesFrom(R C)` | `?[y] : (R(x,y) & C(y))`, `![y] : (R(x,y) => C(y))` |
| `ObjectHasValue(R :a)`, `ObjectHasSelf(R)` | `R(x, i_a)`, `R(x, x)` |
| `ObjectMinCardinality(n R C)` | `$true` if `n = 0`; else `?[y1..yn] :` (each `R(x,yi) & C(yi)`, and the `yi` pairwise different) |
| `ObjectMaxCardinality(n R C)` | `![y] : ~(R(x,y) & C(y))` if `n = 0`; else `![y1..yn+1] :` (each `R(x,yi) & C(yi)`) `=>` (some two `yi` equal) |
| `ObjectExactCardinality(n R C)` | the conjunction of the two above |
| the data forms | the same patterns over the data sort, with a data range `D(v)` in place of `C(y)` (`data-values-argument.md` for `D`) |
| `DataHasValue(:d "0"^^xsd:integer)` | `dp_d(x, lit_int_0)` |

Each axiom is translated by its condition in DS §2.3 (Tables 5 to 10), and the variables that the condition leaves
free are universally quantified; quantifiers inside the class expressions stay as they are. For example
`SubClassOf(C1 C2)` is `![x] : (C1(x) => C2(x))`; `DisjointUnion(K C1 C2)` is
`![x] : (K(x) <=> (C1(x) | C2(x)))` together with `![x] : ~(C1(x) & C2(x))`;
`SubObjectPropertyOf(ObjectPropertyChain(R1 R2) R)` is `![x0,x1,x2] : ((R1(x0,x1) & R2(x1,x2)) => R(x0,x2))`;
`InverseObjectProperties(R1 R2)` is `![x,y] : (R1(x,y) <=> R2(y,x))`. A class assertion `ClassAssertion(C :a)`
becomes `C(i_a)`, a closed formula that may still contain quantifiers: `ClassAssertion(ObjectSomeValuesFrom(:r :A) :a)`
becomes `?[y] : (p_r(i_a,y) & c_A(y))`. The other assertions become ground formulas such as `p_r(i_a, i_b)`,
`~p_r(i_a, i_b)`, `i_a = i_b` or `i_a != i_b`. `DatatypeDefinition(:dt D)` defines a predicate
`dt_def_dt` by `![v] : (dt_def_dt(v) <=> D(v))`. Declarations are not translated. Keys are the one axiom that needs
more than its table row (section 5).

## 4. The eleven questions

A question becomes one satisfiability problem: the translated ontology together with at most one more formula, the
`query` of the problem. Consistency adds nothing. The satisfiability of `A` adds that `A` has a member. An
entailment adds the negation of its conclusion, the axiom whose entailment is tested (the paper's *candidate
entailment*). The table gives what a refutation and a printed model then mean for each question.

| Question key | Formula added | A refutation means | A printed model means |
|---|---|---|---|
| `consistency` | none | inconsistent | consistent |
| `A_sat` | `?[x] : c_A(x)` | `A` is unsatisfiable | `A` is satisfiable |
| `A_sub_B` | `?[x] : (c_A(x) & ~c_B(x))` | `A ⊑ B` is entailed | it is not entailed |
| `T_sub_A` | `?[x] : ~c_A(x)` | `⊤ ⊑ A` is entailed | it is not entailed |
| `a_in_A` | `~c_A(i_a)` | `A(a)` is entailed | it is not entailed |

`B_sat`, `B_sub_A`, `T_sub_B`, `a_in_B`, `b_in_A` and `b_in_B` follow the same pattern. In the quick core the
satisfiability of `A` is the test `A ⊑ ⊥`, so there the answer reads the other way round (README, "Writing a `--cmd`
Adapter").

## 5. Keys

### The formula

A key `HasKey(C (P1 … Pm) (D1 … Dn))` identifies two *named* members of `C` that share a value for each key
property, and for an object property that shared value must itself be named (DS §2.3.5, Table 9). "Named" refers to
the set `NAMED` of an interpretation (DS §2.2). The translation writes `N` for it, as the predicate `named`, and
lets `S_i(x,y) = ?[z] : (named(z) & P_i(x,z) & P_i(y,z))` and `T_j(x,y) = ?[w] : (D_j(x,w) & D_j(y,w))`. The key
becomes

    ![x,y] : ((named(x) & named(y) & C(x) & C(y) & S_1(x,y) & … & S_m(x,y) & T_1(x,y) & … & T_n(x,y)) => x = y)

with the existential variables of `S_i` and `T_j` moved out of the premise as universal ones, which gives an
equivalent formula (`TptpEmitter.trans_axiom`, case `HasKey`). If an
ontology has a key, the problem also contains

    ![x] : (named(x) <=> (x = i_a | x = i_b))

so that `N` is exactly the set of the elements that `a` and `b` denote. Both are named in every ontology of the suite
(`grammar.md`, section 1).

### Why fixing `N` changes no answer

DS §2.2 requires of `NAMED` only that it be a subset of the object domain that contains the element of each named
individual: "NAMED is a subset of ΔI such that (a)I ∈ NAMED for each named individual a ∈ VI". It may contain more.
The translation fixes it to the smallest choice. The following steps show that this changes no answer for the
ontologies and questions of the suite. Let `O` be an ontology of the grammar and `V` the vocabulary of `O` and of
the question; its individuals are `a` and `b`.

1. **The smallest choice is allowed.** Let `I` be an interpretation of `V`, and let `I₀` be `I` with `NAMED`
   replaced by `N₀ = {aᴵ, bᴵ}`. `N₀` is a subset of the object domain and contains the elements of both named
   individuals, so `I₀` is an interpretation (DS §2.2). Since `NAMED` contains `aᴵ` and `bᴵ`, `N₀` is a subset of
   `NAMED`.
2. **Only keys read `NAMED`.** Apart from its definition in DS §2.2, `NAMED` occurs only in the condition for keys
   (Table 9): the extensions of class expressions and data ranges (DS §2.2) and the conditions of the other axioms
   (DS §2.3) do not read it. Every class expression, every other axiom and every conclusion of the eleven questions
   therefore has the same meaning in `I₀` as in `I`.
3. **A smaller `NAMED` keeps a key satisfied.** The condition of Table 9 says: for all `x`, `y`, `z1 … zm`,
   `w1 … wn`, if (`x` and `y` are in `C` and in `NAMED`, each `zi` is a shared `Pi`-value of `x` and `y` and is in
   `NAMED`, and each `wj` is a shared `Dj`-value), then `x = y`. `NAMED` occurs only in the "if" part, and only
   positively. Making it smaller can make the "if" part false for more choices of the variables, never true for more.
   So every key that `I` satisfies, `I₀` satisfies.
4. **Keys occur only in the ontology.** The eleven questions concern consistency, the satisfiability of `A` and
   `B`, and the entailment of class inclusions and class assertions (section 4); none concerns a key, and no axiom
   of the grammar negates a key. By steps 2 and 3,
   `I₀` satisfies every axiom of `O` that `I` satisfies, and a conclusion holds in `I₀` exactly when it holds in `I`.
5. **Models.** The grammar has no anonymous individuals, so a model of `O` is an interpretation that satisfies `O`
   (DS §2.4).
6. **The answers.** By DS §2.5, each answer depends on whether a model of a certain kind exists: an ontology is
   consistent exactly when a model exists; `A` is satisfiable exactly when a model exists in which `A` is not empty;
   and a conclusion is *not* entailed exactly when a model exists in which it fails. Call such a model a model *of
   the kind sought*. By steps 1 to 5, each model `I` of the kind sought gives a model `I₀` of the same kind whose
   `NAMED` is `{aᴵ, bᴵ}`. The converse needs no argument: the models with `NAMED = {aᴵ, bᴵ}` are among all models,
   since DS §2.2 allows this choice of `NAMED` (step 1). So a model of each kind exists if and only if one exists
   with `NAMED = {aᴵ, bᴵ}`, and each answer is the same whether `NAMED` ranges over all allowed sets or is fixed to
   `{aᴵ, bᴵ}`.
7. **The translation.** In every model of a translated problem with a key, `named_def` makes `named` hold of
   exactly the elements that `i_a` and `i_b` denote, so the key formula is the condition of Table 9 read with
   `NAMED = {aᴵ, bᴵ}`. The step needs one hypothesis about the rest of the translation:
   (H) every model of the kind sought with `NAMED = {aᴵ, bᴵ}` yields a model of the problem, and every printed model
   of the problem yields a model of the kind sought.
   Under (H), a refutation shows that no model of the kind sought has `NAMED = {aᴵ, bᴵ}`, and so, by step 6, that
   none exists; a printed model shows that one exists. (H) is a separate argument, not part of this one. For a
   problem without data, take a model of the kind sought with `NAMED = {aᴵ, bᴵ}`: its object part, with `named`
   read as `NAMED`, is a model of the problem. Conversely, a model of the problem, with a data domain of the OWL 2
   datatype map disjoint from its objects and `d` empty, is a model of the kind sought. For a typed problem, `data-values-argument.md` gives (H) for the two outputs that count
   as evidence (section 7): a refutation and a printed finite model.

The argument needs step 4. If a key could be the conclusion of a question, a smaller `NAMED` could make it true
where a larger one makes it false, and fixing `N` could hide a countermodel.

### A worked example

The minimal example `w0072` has two axioms, the same as ontology 1219488 of the complete tier:

    HasKey(owl:Thing (owl:topObjectProperty) ())
    DifferentIndividuals(:a :b)

*By the Direct Semantics.* In every model, `aᴵ` and `bᴵ` are in `NAMED` and in `owl:Thing`. Take `z1 = aᴵ`, which
is in `NAMED`. Since `owl:topObjectProperty` relates every pair of objects, `(aᴵ, aᴵ)` and `(bᴵ, aᴵ)` are in it. The
condition of Table 9 gives `aᴵ = bᴵ`, which `DifferentIndividuals` forbids (Table 10). So the ontology has no
model: it is inconsistent. With `:r` in place of `owl:topObjectProperty`, the interpretation with two objects
`1 = aᴵ`, `2 = bᴵ`, `NAMED = {1, 2}` and `r` empty satisfies both axioms, since no pair shares an `r`-value, so that
ontology is consistent.

*The translated problem* (`evidence/counterexample/w0072/consistent.p`):

    fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
    fof(ax_1, axiom, (![X1, Y2, Z3] : ((named(X1) & named(Y2) & $true & $true & named(Z3) & $true & $true) => (X1 = Y2)))).
    fof(ax_2, axiom, (i_a != i_b)).

The two `$true` after `named(Y2)` are `C(x)` and `C(y)` for `owl:Thing`, and the two after `named(Z3)` are the
universal property at `(x, z)` and `(y, z)`. *The proof* (`consistent.out`, status `Unsatisfiable`) removes the
`$true` atoms and derives `named(i_a)` and `named(i_b)` from `named_def`. It then splits the key's clause in two: the
case that no element is named, which `named(i_a)` refutes, and the equality `x = y` for named `x` and `y`, from which
`named(i_a)` and `named(i_b)` give `i_a = i_b`, against `i_a != i_b`. This is the argument by the Direct Semantics
in first-order form: `S_1(a, b)` holds with `z = a`.

## 6. Data values

Data properties, data ranges and literals are translated over the data sort with six regions of values and witness
constants. Why these neither add nor remove an answer is argued in `data-values-argument.md`.

## 7. Which prover outputs count as evidence

In passes 1 and 3, Vampire is started twice on a problem at the same time: once in its default mode, as a
saturation prover, and once as a finite model finder (`-sa fmb`). Pass 2 starts the model finder alone. Section 8
gives the passes and their limits. Three things are kept apart below: what the driver of a pass accepted while it
ran, what the archived outputs contain, and what the release counts as evidence.

- **A proof.** The driver accepted a proof when the prover exited with status 0, printed the SZS status
  `Unsatisfiable` (or `Theorem`) and printed the start of a proof block or the line `% Refutation found.`
  (`has_proof_block` in `run_s3.py` and `rerun_unsettled_78.py`); it did not require the end line. The release
  counts a proof only with its SZS status and both the start and the end line of the proof block (README, "Reading
  and Re-Checking the Evidence"; the dataset record's README, "The procedure as run"). For each pass that ended with
  a proof, the complete tier's driver records whether the output meets this rule (`strict_proof` in
  `s100k/shard.py`). All 4,771 proofs behind scored tests of the quick core have the status `Unsatisfiable`, the
  line `% SZS output start Proof` and the matching end line, and the version line of Vampire 5.1.2. Nobody
  replayed the steps of a proof.
- **A model** counts when the model finder exits with status 0, prints `Satisfiable` (or `CounterSatisfiable`) and a
  complete `FiniteModel` block between its start and end lines, and when the suite's evaluator (the paper's *model
  checker*), `src/evaluator/model_evaluator.py`, confirms it against the OWL text: the ontology holds in it and the
  conclusion, if any, fails. All 39,898 models behind scored tests of the quick core have this form, and the
  evaluator's command in the README re-checks all of them.
- **"Satisfiable" without a printed model** is never evidence by itself, although it ends a pass, and on a
  consistency question it lets the ten other questions of the ontology be submitted (section 8). In the complete
  tier, a consistency question in this state is settled by a confirmed model that the prover printed for another
  question on the same ontology (the evidence kind `model-same-ontology` of the dataset record); the quick core
  leaves such a question unscored (`manifests/observations.ofn`).
- **One result per pass.** Pass 1 (`solve_problem`) returns the first decisive result it recognises, a proof, a
  printed model or "satisfiable" without a model, and stops the other process. Pass 3 does the same for a proof or
  a printed model. The column `prover_conflict` of the dataset record's `shards.tsv` is zero in every shard.

## 8. The passes

The scripts are in the dataset record's `code.tar.gz` under `code/procedure/jobs/`. A question submitted to the
prover went through pass 1, and through pass 2 or pass 3 only when its previous pass ended with the status that
starts it.

1. **Pass 1** (`s3/run_s3.py`, function `solve_problem`): the prover and the model finder at the same time, each
   with `timeout 30`, Vampire's own limits `-t 28 -m 768`, and 2 GiB of address space. The pass ends with the first
   proof, printed model or "satisfiable" without a model; a question with none of these is *unsettled*.
2. **Pass 2** (`s3/rerun_sat_no_model.py`), only for a question whose pass 1 ended "satisfiable, no model
   printed": the model finder alone with `--unused_predicate_definition_removal off`, under the limits of pass 1.
   It can end with a model, a proof (the model finder can also refute a problem), "satisfiable" without a model
   again, or unsettled.
3. **Pass 3** (`s3/rerun_unsettled_78.py`, function `solve_one_300s`), only for a question whose last pass ended
   unsettled: the prover and the model finder again at the same time, the model finder with the option of pass 2,
   with `timeout 300`, Vampire's limit `-t 295` and the memory limits of pass 1. A question whose pass 2 ended
   "satisfiable" without a model again does not go to pass 3.

In both populations, the consistency question of an ontology is submitted first. Its ten other questions are
submitted only when the consistency question has ended satisfiable, with or without a printed model; an ontology
proved inconsistent answers them all. In the complete tier, the status that decides is the consistency question's
last one, after the passes it needed (`run_ontology` in `s100k/shard.py`); in `evaluate_ontology` of `run_s3.py`,
it is the status after pass 1.

**The complete tier** ran the passes per question in this order (`s100k/shard.py`, which calls the three functions
above); the dataset record's README, "The procedure as run", gives the commands and the hashes of the Vampire
binary.

**The quick core.** Of its 64,295 questions (5,845 ontologies with eleven questions each), 44,855 were submitted:
the 44,669 scored tests and 186 of the 286 unscored observations (172 consistency questions settled only by models
of other questions, 13 questions left undecided, and the consistency question of `c2413`). Not submitted were the
other 100 observations, the ten further questions of the nine ontologies whose consistency stayed undecided and of
`c2413`, and the 19,340 further questions of the ontologies proved inconsistent (README, "The Quick Core: Two Tiers
and Counts"; `tools/recount_scored_set.py` recounts the observations). The dataset record holds the solver of pass 1
and the rule that starts the ten further questions (`evaluate_ontology` in `run_s3.py`), the script of pass 2, and
the script of pass 3, whose documentation string names 78 unsettled questions, five of them from a sample of the
complete tier that is not part of the quick core. The scripts that started pass 1 on the quick core are not in the
record. In addition, `run_s3.py` reran two minimal examples once, with a limit of 120 s per call, after their first
outputs had ended before the models were printed (the first stage of its function `main`).

## 9. Checks of the translation

The README describes three checks that do not rest on Vampire alone.

- The evaluator confirms every printed model behind a scored test against the OWL text.
- E 3.5.14 was given the same translated problems. It reports as unsatisfiable all 618,825 proved problems of the
  complete tier and 4,767 of the 4,771 proved problems of the quick core; it reports none of the proved problems
  satisfiable, and on the other four of the quick core it ends without a verdict. It was also given model-backed
  problems as controls and reports none of them unsatisfiable: 2,987 of 3,000 from the complete tier and 294 of 300
  from the quick core are satisfiable, and the rest end without a verdict (`evidence/e-prover/`; the dataset
  record's README). E checks the verdict on the translated problem, not the translation from OWL.
- The unchanged translation was run on the approved OWL 2 DL cases of the W3C conformance suite, one test row at a
  time. A row was taken under the strict rule when the translator renders that row's input exactly (the suite's
  datatypes and literals, no annotations, no anonymous individuals): for a consistency or inconsistency row its
  premise, for an entailment row its premise and its conclusion, which is reduced to consistency problems. One row
  of a case can thus be taken and another not. Of the 166 rows taken, 158 agree with the Working Group's answer, 51
  of them by a printed model that the evaluator cannot read, and 8 stay open; none disagrees (`evidence/w3c-check/`).
