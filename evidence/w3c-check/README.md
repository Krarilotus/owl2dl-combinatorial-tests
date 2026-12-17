# The suite's translation checked against the W3C's approved OWL 2 DL cases

The suite's expected answers rest on its own translation from OWL 2 to first-order logic
(`src/translator/owl_to_tptp.py`). This folder checks that translation against the answers of the W3C OWL Working
Group: the approved test cases of the W3C OWL 2 conformance suite with species DL, put through the unchanged
translator and Vampire 5.1.2, as the suite's own questions are.

**Result: no disagreement, ten rows open.** A *row* is one W3C test type of a case (a case that is both a
consistency test and an entailment test has two rows). On every row where the prover gave an answer, it matches the
Working Group's answer. On the strict population below, 158 of the 166 rows taken agree, 51 of them backed by a
printed model that our evaluator could not read, and 8 stay open; 2 more rows stay open among the premises with
anonymous individuals.

    python3 -I evidence/w3c-check/recount.py evidence/w3c-check
    python3 -I evidence/w3c-check/recount.py evidence/w3c-check/suite-sample

The first recounts, from the files of this folder, the reach of the translation, the rows not taken and why, the
prover's verdicts against the W3C's answers and the model checks; the second does the same for the sample of the
suite's own entailment tests of step 4 below (400 rows: 78 refused by the key guard, 322 agree). The conversion check
of step 2 (57 texts) is not recounted from this folder: rerun `code/check_conversion.py` after steps 1 and 2.

## Two populations, kept apart

**Strict.** The translator takes a case only where it renders it exactly: the suite's three datatypes
(`rdfs:Literal`, `xsd:integer`, `xsd:string`, or one the ontology defines), the integer literals 0 and 1, no
annotations, no anonymous individuals. Of the 266 approved OWL 2 DL cases (350 test rows), it takes 166 rows. On
158 of them the prover's verdict equals the Working Group's answer: 107 by a proof or a model the suite's evaluator
confirmed, 51 by a printed model the evaluator cannot read (below). 8 stay open, because Vampire reports them
satisfiable without printing a model. None disagrees.

**Premises with anonymous individuals.** Reading an anonymous individual in a premise as a fresh named constant
adds 90 rows, of which 88 agree and 2 stay open. The reading is sound: under the Direct Semantics an anonymous
individual in a premise is an existential, and a fresh constant in its place keeps satisfiability, and with it every
entailment the premise has. It is used only where the case has no key, and never in a conclusion.

| W3C type | Rows | Strict: taken | Strict: agree | Strict: open | Anonymous premises: taken | Agree | Open | Not taken |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Consistency | 169 | 98 | 90 | 8 | 28 | 26 | 2 | 43 |
| Inconsistency | 97 | 14 | 14 | 0 | 61 | 61 | 0 | 22 |
| Positive entailment | 75 | 49 | 49 | 0 | 1 | 1 | 0 | 25 |
| Negative entailment | 9 | 5 | 5 | 0 | 0 | 0 | 0 | 4 |
| **All** | **350** | **166** | **158** | **8** | **90** | **88** | **2** | **94** |

By case: 193 of the 266 cases have every row taken (104 of them strictly), 8 have some rows taken, and 65 have
none.

What backs the agreeing rows:

| Evidence | Strict | Anonymous premises |
|---|---:|---:|
| proof (an entailment row: one proof per negated conclusion axiom, all present) | 63 | 62 |
| printed model, confirmed by the suite's evaluator | 44 | 5 |
| printed model, not checkable: names outside the evaluator's fixed vocabulary | 51 | 21 |

Of the 122 printed models, the evaluator confirmed 50, refuted none, and could not read 72: it knows only the suite's
vocabulary `:A :B :r :s :d :a :b`, so a model can be checked only when the case fits that vocabulary under a
renaming. The evaluator was not changed. The 50 confirmed models back 49 rows: the negative entailment row of
WebOnt-equivalentClass-005 has two confirmed models (problems `neg-1` and `neg-2`, `models.tsv`).

## The 10 rows without an answer

All 10 are ConsistencyTest rows whose W3C answer is "consistent"; none is counted as agreeing. On the eight strict
rows (`FS2RDF-no-builtin-prefixes-ar`, `FS2RDF-same-individual-2-ar`, `WebOnt-I5.26-009`, `WebOnt-I5.26-010`,
`WebOnt-I5.5-005`, `WebOnt-I5.8-011`, `WebOnt-equivalentClass-006`, `WebOnt-miscellaneous-303`) Vampire's prover and
model finder report `SZS status Satisfiable` but print no model, also after the rerun with
`--unused_predicate_definition_removal off`: after preprocessing nothing is left to satisfy. In the suite such a case
is settled by a confirmed model of another question on the same ontology; these W3C rows have no such question. On
the two rows with anonymous premises (`WebOnt-description-logic-020`, `-021`) the model finder reported a finite
model found but printed nothing until the 300 s limit, and the prover saturated, which is not accepted as evidence.

## How a row was run

1. **Cases.** The W3C's export of the approved test cases holds 355 cases, 266 of them with species DL
   (`data/cases.tsv`).
2. **Syntax.** The W3C's own Functional-Style Syntax text is used wherever the export has it; elsewhere the RDF/XML
   is converted with the OWL API 4.1.3. Where the W3C gives a case in both syntaxes (57 texts), 52 conversions agree
   axiom for axiom, three differ only in form, and two differ in content (the W3C's RDF/XML of
   New-Feature-Keys-007 lacks an axiom its Functional-Style text has; in New-Feature-ObjectPropertyChain-BJP-003 the
   conversion turns an undeclared property into an annotation); in all five the W3C's text was used.
3. **Translation.** The repository's `src/translator/owl_to_tptp.py` as of v1.0.0, imported and called unchanged.
   A gate refuses what it would accept but render wrongly: a datatype outside the three (read as an uninterpreted
   predicate) and an anonymous individual (read as a named constant) in the strict population.
4. **Entailment.** The translator asks only the suite's eleven fixed questions, so each conclusion axiom α is
   reduced: O ⊨ α iff O ∪ ¬α is inconsistent, with ¬α written in OWL with fresh named individuals as witnesses. A case
   with a key is refused whenever a witness would be needed, because a fresh named individual changes what a key may
   equate. Checked first on the suite's own answers: of a seeded sample of 400 quick-core entailment tests (100 from
   each of the four strata of tier and polarity, seed 20261216), the key guard refused 78; all 322 others reproduce
   the recorded answer (170 by proof, 152 by model, every model confirmed by the evaluator). For an entailment row
   the model is checked against the W3C's own conclusion, not against the negation.
5. **Prover.** Vampire 5.1.2 (release zip SHA-256 `133311fd…009e`, binary `b9bd7e66…e3b1`), prover and model
   finder (`-sa fmb`) raced, as in the suite's procedure. A proof counts only with its SZS status and a complete
   proof block, a model only with a complete finite-model block; "satisfiable, no model" gets a rerun with
   `--unused_predicate_definition_removal off`. Limits: `-t 300` from the start, a deadline at 310 s, no memory
   limit on Vampire; peak memory was 34 MB. A row that reached the deadline was recorded as no answer; no logical
   verdict was ever inferred from a time-out. The longest runs were the two 310 s rows above.
6. **Model check.** The repository's `src/evaluator/model_evaluator.py`, unchanged, on every printed model.

## What stops the 94 rows not taken

First stop per row (`data/reach.tsv`):

| Stop | Rows |
|---|---:|
| literal outside the integers 0 and 1 (strings, other numbers, typed literals) | 38 |
| annotations: AnnotationAssertion 11, in a conclusion 7 (two of these from the conversion: an undeclared property in BJP-003 and a restriction the OWL API could not parse in I5.26-010), Annotation 2, axiom annotation 1, AnnotationPropertyRange 1 | 22 |
| datatypes outside the three: xsd:byte 4, nonNegativeInteger 3, owl:real 3, dateTime 2, boolean 2, short 2, positiveInteger 1, float 1, owl:rational 1 | 19 |
| conclusion is a DataPropertyRange (not reduced) | 4 |
| imports of ontologies not available offline (imports-011, miscellaneous-001, -002) | 4 |
| anonymous individual in a conclusion | 3 |
| conclusion holds only declarations (nothing to prove) | 3 |
| facet outside min/maxInclusive 0 or 1 | 1 |

**The 65 cases with no row taken** are listed with every reason in `reasons.tsv` (rows `0/…`). A case can have
several reasons: 40 have literals outside 0 and 1 or a facet the grammar lacks (for 31 that is the only reason;
Keys-001 to -007 all assert string keys), 17 a datatype outside the three, 14 annotations, 4 a DataPropertyRange
conclusion, 3 rely on imports, and 1 has an anonymous individual in its conclusion.

## Rerunning the check

From this folder, with Python 3.11 or later (standard library), and for steps 2 and 4 Java 21 with the OWL API 4.1.3
and its dependencies in the local Maven cache (`code/convert_all.sh` lists the jars) and Linux x86-64 with `curl`.
`W` is the absolute path of this folder, `REPO` the repository root. The input is the W3C's export of the approved
OWL 2 test cases, `all.rdf` (SHA-256 `6236dab71c2264903131042808e79e4aa41afab528f7cf6e633d2e3926b89b04`).

```bash
python3 -I code/extract_cases.py all.rdf "$W/data"                 # 1. the 266 DL cases -> data/
bash code/convert_all.sh                                            # 2. RDF/XML -> Functional-Style Syntax
python3 -I code/check_conversion.py "$W"                            #    the conversion against the W3C's own text
python3 -I code/classify.py "$W"                                    # 3. reach, gate, negations, translation -> problems/
python3 -I code/reasons.py "$W"                                     #    every stop per case -> reasons.tsv
bash code/run_prover.sh out                                         # 4. Vampire over problems/ (Linux x86-64)
python3 -I code/compare.py "$W" "$W/out/solve"                      # 5. evaluator on every model; verdicts against the W3C
python3 -I recount.py "$W"                                          # 6. every number of this README
# the same pipeline on a seeded sample of the suite's own entailment tests:
python3 -I code/sample_suite.py "$REPO/manifests" "$W/suite-sample" 100 20261216
python3 -I code/classify.py "$W/suite-sample"
bash code/run_prover.sh out-sample suite-sample/problems
python3 -I code/compare.py "$W/suite-sample" "$W/out-sample/solve"
python3 -I recount.py "$W/suite-sample"
```

The scripts import the repository's own translator (`src/translator/owl_to_tptp.py`) and evaluator
(`src/evaluator/model_evaluator.py`); our run used byte-identical copies of both. `runs/p-problems.sha`,
`runs/p-suite-sample-problems.sha` and `runs/regen.sha` hold the SHA-256 of every problem we ran, so a rerun's
`problems/` can be compared with ours before the prover runs.

## Files

| File | What |
|---|---|
| `recount.py` | recounts every number above from the files below |
| `data/cases.tsv` | the 266 approved DL cases: key, identifier, W3C types, semantics, files |
| `data/reach.tsv` | per row: taken (`in`) or not, the first stop, problems, sources of the text, renaming |
| `compare.tsv` | per row taken: the W3C answer, the prover's, the evidence, agree or not |
| `models.tsv` | per printed model: the evaluator's verdict |
| `reasons.tsv` | per case with a row not taken: rows taken and every reason |
| `code/` | the pipeline, steps 1 to 5 above |
| `runs/w3c-cases/` | the prover run on the W3C rows: `index.tsv`, `solve/results.tsv` (per problem the verdict, the evidence, and the prover's and model finder's exit code, SZS status, seconds and peak memory), `solve/runs/<case>/<problem>.{prover,fmb,fmb2}.out` (Vampire's outputs), the log, Vampire's version and source |
| `runs/suite-sample/` | the same for the sample of the suite's own tests |
| `suite-sample/` | the sample's `compare.tsv`, `models.tsv` and `data/` tables (`recount.py suite-sample` recounts them) |
| `runs/*.sha` | SHA-256 of every problem run |

Case keys are the W3C's test-case names as they appear in its export (with `-2D` for `-` and `-3A` for `:`).
