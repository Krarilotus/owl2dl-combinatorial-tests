# owl2dl-combinatorial-tests

[![DOI](https://zenodo.org/badge/github/1492453920.svg)](https://doi.org/10.5281/zenodo.25087633)

Small OWL 2 DL conformance tests in the W3C OWL 2 Conformance Test Case format (Direct Semantics, Functional-Style Syntax), whose expected answers depend on no DL reasoner. Every scored answer is backed by a first-order proof or finite model from Vampire 5.1.2, produced through the translator shipped in this repository, and all 39,898 printed finite models are re-checked directly against OWL 2 Direct Semantics by the bundled independent evaluator.

The suite has three parts. The **complete tier** is every OWL 2 DL ontology of the suite's grammar with one, two or
three distinct axioms whose sizes add up to at most four, up to renaming: 2,761,335 ontologies with eleven questions
each, 30,374,685 questions, of which 30,373,845 have an expected answer with its proof or checked model and 840 have
none. Its name, scope 4,4,4, gives the size bound for one, two and three axioms; the size rules and the renamings are
under "Re-Running the Translator, Model Evaluator, and Unit Tests". "OWL 2 DL" reads the global restrictions as SROIQ
and the OWL API's profile checker do; a stricter reading of simplicity excludes 165 of the 8,814 complete-tier
ontologies on which the three reasoners' answers differ (see "New in v1.1.0"). The complete tier is its own dataset
record, [Download the complete tier](https://doi.org/10.5281/zenodo.25315194), with a scorer for any reasoner (see "Using the
Complete Tier" below); use version 1.1.0 of this repository with it. The **quick core**, in this repository, is the
two tiers below: 44,669 tests on 5,835 of their 5,845 ontologies.

## The Quick Core: Two Tiers and Counts

The quick core contains **5,845** small OWL 2 DL ontologies with eleven questions each. **44,669** of their
questions are scored tests, on 5,835 of the ontologies: 4,771 rest on a proof and 39,898 on a printed finite model.
**286** further questions are unscored observations. The other 19,340 questions are the ten further questions of each
of the 1,934 ontologies proved inconsistent; they have no entry of their own, since the ontology's
`InconsistencyTest` stands for them (5,845 × 11 − 44,669 − 286 = 19,340).

| Tier | Manifest | Ontologies (with a scored test) | How they were built | Scored tests | Unscored obs. |
|---|---|---:|---|---:|---:|
| **Coverage tier** (`coverage`) | `manifests/gold-coverage.ofn` | 3,354 (3,351) | 3–6 axioms, chosen without asking any reasoner so that every three of the grammar's 67 features occur together in at least one ontology (all 47,905 triples) | **27,955** | 39 |
| **Minimal examples** (`counterexample`) | `manifests/gold-counterexample.ofn` | 2,491 (2,484) | Minimal ontologies on which NRESE 0.1.0 and HermiT or Openllet answered differently in the complete tier: no proper subset of an ontology's axioms shows the difference | **16,714** | 247 |
| **Total** | both manifests (+ `observations.ofn`) | **5,845** (5,835) | Only assertions with a printed proof or printed finite model are scored | **44,669** | **286** |

Breakdown by W3C test type (also in `summary.tsv`):

| Tier | `ConsistencyTest` | `InconsistencyTest` | `PositiveEntailmentTest` | `NegativeEntailmentTest` | Scored total |
|---|---:|---:|---:|---:|---:|
| `coverage` (coverage tier) | 2,459 | 890 | 515 | 24,091 | **27,955** |
| `counterexample` (minimal examples) | 1,270 | 1,044 | 2,322 | 12,078 | **16,714** |
| **Total** | **3,729** | **1,934** | **2,837** | **36,169** | **44,669** |

A consistent ontology can contribute a consistency test and up to ten entailment tests; a proved-inconsistent one
contributes one `InconsistencyTest`. *Unscored observations* (`manifests/observations.ofn`, 286 entries; their
`suite:observedAnswer` and status `unsettled` are not expected answers): 172 consistency questions whose ontology is
consistent by a model printed for another of its questions but not for this one (the complete tier counts such a
model as evidence, the quick core does not), 13 questions the prover left undecided, the consistency question of
`c2413`, and 100 questions not put to the prover, the ten of each of the nine ontologies whose consistency is
undecided and of `c2413`. `c2413` is proved inconsistent, and the proof stands: a selection rule of v1.0.0 left it
out because the archived NRESE run had timed out on it. The rule is kept so
that the scored tests of v1.0.0 stay unchanged in v1.1.0. Reasoners' answers chose which ontologies became minimal
examples; they never chose an expected answer, and agreement between reasoners never promotes an entry into the
scored manifests.

**Names in the paper and in the files.** The prose here uses the paper's names. Files, manifest fields and the
v1.0.0 runner's output keep the names they had in v1.0.0; they are not renamed, so that every path and field stays
as it was:

| Name in the paper | Name in files, fields and output | What it is |
|---|---|---|
| complete tier | `scope-4-4-4`; "survey" (as in `per-test-results/nrese/survey-1.5.0/`) | every ontology of the grammar at scope 4,4,4 (the dataset record) |
| coverage tier | `coverage`, `cov-` (test ids), `gold-coverage.ofn`, "triple set", `triple-set` (class column) | ontologies chosen so that every three of the grammar's 67 features occur together; *coverage* is of these feature triples, not of all of OWL |
| minimal examples | `counterexample`, `ce-` (test ids), `gold-counterexample.ofn`, "minimal disagreements", "witness" (`witness-answers.tsv`, `earlier_witness`) | ontologies on which NRESE 0.1.0 and HermiT or Openllet answered differently, and no proper subset of whose axioms shows that difference (an example of a disagreement, not a countermodel) |
| quick core | both `gold-*.ofn` manifests | the coverage tier and the minimal examples together |
| scored test | "gold" | a question whose expected answer rests on a printed proof or finite model of its own |
| unscored question | "observation" (`observations.ofn`, verdict `observation`), `suite:observedAnswer`, status `unsettled` | a question of the quick core with no scored expectation; its observed answer is not an expected answer |
| group | "class" (`suite:classLabel`, column `class_label`, *Class* in `summary.md`) | a minimal example's disagreement group, named by the system that disagreed with NRESE 0.1.0 (H HermiT, O Openllet) and a number |
| the first run | `per-test-results/<system>/`, `per-test-results/PROTOCOL-first-run.md`, `adapters/as-run/` | the systems on the quick core with 20 s per question, eight rows (`tools/recount_outcomes.py --first-run`); its repeats are the "repeat" runs (`repeat/`, `repeats/`) and Konclude's "raw run" (`raw-run/`) |
| the second run | `per-test-results/second-run/`, `per-test-results/PROTOCOL.md`, `adapters/konclude/`, `adapters/java-second-run/`, `tools/recount_second_run.py`, `tools/recount_second_run_konclude.py`, `tools/recount_second_run_konclude_070.py`, `tools/recount_timeout_populations.py`, `tools/recount_shared_answers.py` | the systems on the quick core with 600 s per question (rows run earlier at 300 s, where no call reached that limit, stand; in Konclude 0.7.0's row calls did reach it, its README), every attempt per test; its rows are the paper's table of outcomes per test (`tools/recount_outcomes.py`) |

A group in words, for example O1: Openllet does not treat `owl:topObjectProperty` as relating every pair of objects
(996 examples). An ontology can be in two groups (`H1,O1`); the rules are in `tools/groups/recount_groups.py`, and
coverage ontologies carry the label `triple-set` in place of a group. Ontology ids: `w0001` … are minimal examples,
`c0001` … coverage ontologies; test ids add a tier prefix and the question, as `ce-w0001-A_sat` or
`cov-c1860-consistent`; in file paths `<oid>` is the ontology id and `<q>` the question. *U* is the universal object
property `owl:topObjectProperty`. NRESE is the suite authors' own reasoner; `ours` in
`tools/groups/witness-answers.tsv` is NRESE 0.1.0.

## Using the Complete Tier

The dataset record holds the complete tier as one table, `expected-answers.tsv.gz`: one line per ontology and
question (`ontology`, `question`, `expected`, `evidence`, `evidence_file`), the ontologies in `scope-4-4-4.tsv.xz`
(one OWL 2 Functional-Style Syntax document per line), and scripts that need only Python 3.11 or later:

- `score_answers.py` scores the answer files of any number of reasoners (one line per question,
  `ONTOLOGY<TAB>QUESTION<TAB>ANSWER`, or one compact code per ontology) and prints how many answers it compared, how
  many match the expected one or differ from it, and how many have no expected answer or were not given; with
  `--out DIR` it also lists every differing answer with the file that holds its proof or model (the archive chain
  to it when `index-shard.tsv.gz` and `bundles.tsv` are beside the table, else only the member's name). It stops on
  any line it cannot read, with the line number.
- `answer_file.py` writes such a file by calling the same `--cmd` adapter as `run-suite`, read by the same rule (see
  "Writing a `--cmd` Adapter"), over a range of ontologies. It follows your reasoner's consistency answer: it asks
  the ten other questions only after "consistent", so a wrong "inconsistent" leaves those ten out of the file, while
  a manifest follows the expected consistency and the runner still tests them.
- `write_manifest.py` writes any range of the complete tier as a manifest in this repository's format and question
  keys, so `run-suite --manifest slice.ofn --cmd '...'` runs it like the quick core.

Of the 30,374,685 questions, 24,800,175 have evidence of their own or of the same ontology: a proof by Vampire 5.1.2
(618,825; checked by its SZS status and a complete proof block, and E 3.5.14 reported each of these problems
unsatisfiable too), a finite model the suite's evaluator confirmed (24,127,502), or a confirmed model of the same
ontology for consistency (53,848). 5,573,670 follow from a proved inconsistency. That makes 30,373,845 expected
answers; 120 questions put to the prover stayed undecided under the run's limits and 720 were not asked because
consistency stayed open. `docs/questions-without-finite-witnesses.md` answers these 840 by written argument (the
paper's hand proofs), argued per group of ontologies, each ontology assigned to its group by an exact match of its
axioms; the record's table keeps `-` on them, the state the automatic run left. The record's README gives a worked example (ontology 9957), the answer format, how to find
the evidence for a differing answer, and how long our runs took. HermiT and Openllet ran over all 2,761,335
ontologies through the OWL API driver `src/runner` (`smallscope.Scope`: at most 20 s per ontology, a heap of 1,536
MiB per Java process); their recorded times add up to 3.0 and 14.6 hours, and HermiT gave no answer on 348
ontologies, Openllet on 143,907. NRESE 1.5.0 answered all 2,761,335 ontologies in three parts of 121, 116 and 151
seconds, 388 seconds in all.

## Repository Layout and Size

> **Clone / disk size note:** the repository contains ~91,300 files (**~60 MiB** git clone: v1.0.0's history packs to ~31 MiB and v1.1.0 adds ~27 MiB of mostly compressed files; **~1 GiB** unpacked, mostly small `.p` and `.out` evidence files). On Windows or slow filesystems, cloning or running `git status` can take a minute.

```text
owl2dl-combinatorial-tests/
├── manifests/
│   ├── gold-coverage.ofn         # 27,955 scored tests (coverage tier, ~70 MiB)
│   ├── gold-counterexample.ofn   # 16,714 scored tests (minimal examples, ~36 MiB)
│   └── observations.ofn          # 286 unscored observations
├── evidence/<tier>/<oid>/<q>.{p,out}  # 44,669 TPTP inputs + Vampire proofs/models
├── evidence/e-prover/            # (v1.1.0) E 3.5.14 on the 4,771 refutations and 300 model-backed controls
├── evidence/w3c-check/           # (v1.1.0) the translation checked against the W3C's approved OWL 2 DL cases
├── evidence/saturation/          # (v1.1.0) Vampire and E on the 133 questions without finite witnesses
├── per-test-results/<system>/    # (v1.1.0) the first run: per-test results of seven systems under one protocol (per-test-results/PROTOCOL-first-run.md)
├── per-test-results/second-run/   # (v1.1.0) the second run, every attempt per test: the rows of the paper's table of outcomes per test (per-test-results/PROTOCOL.md)
├── adapters/                     # (v1.1.0) the --cmd adapters (Java, NRESE, rustdl, KM, Konclude), as-run/ (the files the first run used), java-second-run/ and template/
├── tools/recount_outcomes.py     # (v1.1.0) recounts the paper's table of outcomes per test (the second run's rows); --first-run: the first run's eight rows
├── tools/recount_details.py      # (v1.1.0) recounts per-test-results/DETAILS.md, the details the paper leaves to the release
├── tools/recount_evaluation.py   # (v1.1.0) recounts the paper's numbers on the seven systems and PROTOCOL-first-run.md, RUNS.md
├── tools/recount_survey.py       # (v1.1.0) compares NRESE 1.5.0's answers on the complete tier with the dataset record's 0.1.0 answers
├── tools/recount_abstract.py     # (v1.1.0) recounts the abstract's numbers that manifests/ and per-test-results/ hold
├── tools/retained.rs             # (v1.1.0) counts the feature triples of the scored ontologies (copy to src/enumerator/examples/)
├── tools/rescore_konclude.py     # (v1.1.0) scores Konclude 0.7.0's runs by the adapter's general rule
├── tools/groups/                 # (v1.1.0) the classifier behind the class labels, and a recount of the paper's groups table
├── tools/recount_scored_set.py   # (v1.1.0) recounts the scored set by tier and type and the 286 unscored questions
├── tools/recount_legality.py     # (v1.1.0) recounts the examples left under a stricter reading of OWL 2 DL (needs the record)
├── tools/recount_eprover.py      # (v1.1.0) recounts the runs with E 3.5.14 (evidence/e-prover/)
├── tools/recount_second_run.py  # (v1.1.0) recounts the second run's rows of HermiT, JFact, KM, rustdl, Openllet and NRESE (per-test-results/second-run/)
├── tools/recount_shared_answers.py # (v1.1.0) recounts the three systems' shared answers on the 218 and the ten in the second run
├── tools/recount_second_run_konclude.py # (v1.1.0) recounts Konclude's two rows of the second run (per-test-results/second-run/)
├── tools/recount_timeout_populations.py # (v1.1.0) recounts the cells of the first-run time-outs of Openllet, JFact and KM (per-test-results/second-run/<system>/timeout-population/)
├── tools/recount_second_run_konclude_070.py # (v1.1.0) recounts Konclude 0.7.0's row of the second run in both readings (per-test-results/second-run/konclude-0.7.0/)
├── tools/recount_konclude_070_overshare.py # (v1.1.0) recounts its 103 over-share tests (per-test-results/second-run/konclude-0.7.0/overshare/)
├── tools/recount_saturation.py  # (v1.1.0) recounts the saturation run (evidence/saturation/)
├── tools/simple-role-marking/   # (v1.1.0) recounts the ontologies that the list of composite properties as written would add, and runs the OWL API's profile check on them (needs the record)
├── docs/derivations-218.{md,tsv} # (v1.1.0) written derivations for the 218 tests where a proof contradicts three systems
├── docs/derivations-10.{md,tsv}  # (v1.1.0) the same for ten further tests (seven minimal examples, three coverage tests)
├── docs/questions-without-finite-witnesses.{md,tsv} # (v1.1.0) written answers to the questions no proof or finite model can settle
├── docs/build_questions_table.py # (v1.1.0) rebuilds that table from the record and manifests/
├── docs/data-values-argument.md  # (v1.1.0) why the data-value regions and witness constants neither add nor lose an answer
├── docs/grammar.md               # (v1.1.0) the grammar: forms and sizes, limits on operands, renamings, both readings of the restriction on simple roles
├── docs/translation.md           # (v1.1.0) the first-order translation, keys and why fixing NAMED changes no answer, what counts as evidence
├── docs/derivations-groups.md    # (v1.1.0) written derivations for the example of each of the 14 groups, and the groups' counts
├── src/
│   ├── runsuite/                 # Python 3.11+ stdlib CLI runner (run-suite) + tests
│   ├── runner/                   # Optional Java 21 / Maven OWL API runner (HermiT, Openllet, JFact)
│   ├── translator/               # OWL 2 Functional-Style Syntax -> TPTP translator + tests
│   ├── evaluator/                # Independent OWL 2 Direct Semantics finite-model evaluator + tests
│   └── enumerator/               # Rust bounded enumerator and greedy feature-triple generator
├── summary.tsv                   # Machine-readable counts by tier, test type, and class label
├── SHA256SUMS                    # SHA-256 of every other file (see "Verifying the Files")
├── CITATION.cff / .zenodo.json   # Citation and archival metadata
└── LICENSE / LICENSE-DATA / LICENSE-MIT / LICENSE-APACHE
```

## Quickstart

Running any external command-line reasoner requires **Python 3.11+ only** for the harness (standard library only; no Java or Maven); your reasoner needs its own runtime. On Linux, `prlimit` (`util-linux`) enforces a 2 GiB virtual-memory cap by default when available.

A runnable first test, from the repository root: the first ten minimal ontologies with the template adapter
`adapters/template/adapter_template.py`, a reasoner that knows nothing (every ontology consistent, nothing
entailed):

```bash
python3 src/runsuite/run_suite.py --manifest manifests/gold-counterexample.ofn --limit-ontologies 10 \
  --cmd 'python3 adapters/template/adapter_template.py {premise} {conclusion} {task}' --out results-first10
```

It runs 104 tests on `w0001` to `w0010` and reports 104 answers compared, 88 pass and 16 fail. Copy the template,
call your reasoner in its `answer()`, and run the tiers:

```bash
# 1. The smaller tier, the minimal examples (16,714 tests)
./src/runsuite/run-suite --manifest manifests/gold-counterexample.ofn \
  --cmd 'python3 my_adapter.py {premise} {conclusion} {task}' --out results-minimal

# 2. All 44,669 scored tests (passing the repo root loads both scored manifests)
./src/runsuite/run-suite --manifest . \
  --cmd 'python3 my_adapter.py {premise} {conclusion} {task}' --out results

# 3. Totals and the answers that differ, with the path of each proof or model
cat results/summary.md && head -n 20 results/failures.tsv
```

*(If executable bits are not preserved, invoke `python3 src/runsuite/run_suite.py` instead of `./src/runsuite/run-suite`. On Windows write the paths inside `--cmd` with forward slashes: the template is split like a POSIX shell line.)*

Before attributing a failed test to your reasoner, run the tests of its ontology again on their own (for example
`--ontologies w0072 --jobs 1`): the difference may also come from the adapter, the test, a different reading of a
restriction of OWL 2, or the limits of the run (time, memory, tests running side by side). `failures.tsv` names the
proof or model behind each expected answer, so the test itself can be checked as well. The second run of the systems
in the paper repeated every test that did not match ([`per-test-results/PROTOCOL.md`](per-test-results/PROTOCOL.md)).

`run-suite` starts one new process per test. How long a tier takes depends mostly on your reasoner's start-up:
measure 100 tests first (`--limit-ontologies 10` gives about 100) and multiply by the number of tests divided by 100,
at the same `--jobs`. `--ontologies 'w0048,c0001'` runs all tests of the named ontologies (quote the list, so that
no shell or wrapper splits it at the comma).

On Windows, in PowerShell, the first example is one line (with `python` the Python 3.11+ on your path; the paths
inside `--cmd` keep their forward slashes):

```powershell
python src/runsuite/run_suite.py --manifest manifests/gold-counterexample.ofn --limit-ontologies 10 --cmd "python adapters/template/adapter_template.py {premise} {conclusion} {task}" --out results-first10; Get-Content results-first10/summary.md -TotalCount 20
```

### Using `run-suite` in CI

By default, `run-suite` exits `0` after writing `summary.md`, `results.tsv`, and `failures.tsv` so benchmark runs finish and write full reports; that exit status says nothing about conformance. Pass **`--fail-on-fail`** (alias **`--ci`**) in CI to exit `1` whenever any scored test records `fail`, `error`, or `timeout` (not `unsupported`), and **`--require-answers`** to exit `1` when no scored test got an answer that could be compared (all unsupported, error or timeout):

```bash
./src/runsuite/run-suite --manifest . --fail-on-fail --require-answers \
  --cmd 'python3 my_adapter.py {premise} {conclusion} {task}' --out results
```

**Options:** `--jobs N` (how many tests run at once, each in its own process; default `4`), `--timeout S` (seconds per test/ontology; default `600`; passed to the adapter as `{timeout}`), `--mem-mb M` (an address-space cap in MiB through Linux `prlimit`; default `0`, no cap), `--observations` (also run `manifests/observations.ofn` as unscored `observation` rows), `--fail-on-fail` / `--ci` (exit `1` on any scored `fail`, `error`, or `timeout`), `--require-answers` (exit `1` when no answer was compared), `--ontologies ID,...` and `--limit-ontologies N` (only the tests of the named ontologies, or of the first N in manifest order; every test of each, never part of one).

## Writing a `--cmd` Adapter

This is the one contract for an adapter: `run-suite --cmd` and the complete tier's `answer_file.py` both follow it,
and `adapters/template/adapter_template.py` (also in the dataset record) implements it.

For each test, `run-suite` writes two temporary Functional-Style Syntax files (`premise.ofn` and `conclusion.ofn`) and substitutes `{premise}`, `{conclusion}`, and optional `{task}` (`consistency` or `entailment`) and `{timeout}` (the seconds of `--timeout`).

- **Premise vocabulary:** every premise declares `:A`, `:B`, `:r`, `:s`, `:d`, `:a`, `:b` (and `:dt` when a `DatatypeDefinition` is present) under prefix `:=<http://example.org/scope#>`.
- **Conclusion shapes:** entailment tests contain one logical axiom in `conclusion.ofn`—one of six `SubClassOf` forms (`:A ⊑ ⊥`, `:B ⊑ ⊥`, `:A ⊑ :B`, `:B ⊑ :A`, `⊤ ⊑ :A`, `⊤ ⊑ :B`) or four `ClassAssertion` forms (`:A(:a)`, `:B(:a)`, `:A(:b)`, `:B(:b)`).
- **Consistency tests:** `conclusion.ofn` receives the W3C Conformance Appendix inconsistent ontology `SubClassOf(owl:Thing owl:Nothing)`, which is entailed if and only if the premise is inconsistent.
- **Polarity:** satisfiability is asked as an entailment. For `A_sat` the conclusion is `:A ⊑ ⊥`, so `true` means A is unsatisfiable and `false` that A is satisfiable; for consistency, `true` (the premise entails `⊤ ⊑ ⊥`) means inconsistent. Prefer the explicit words `consistent` and `inconsistent` for consistency. Three names differ:
  the question key (`consistent` in the quick core, `consistency` in the dataset record), the adapter's output word,
  and the answer recorded. On the consistency question, output `false` is recorded as `consistent` (in an answer
  file of the dataset record: `consistency<TAB>consistent`); on `A_sat`, output `false` is recorded as
  `not_entailed` here and written `satisfiable` in an answer file.
- **Time limit:** the caller sets it (`--timeout`, as `{timeout}` if the adapter needs it); an adapter sets no time limit of its own.

Concrete pair passed to `--cmd` for `ce-w0048-B_sub_A` (`{task}` = `entailment`):

```text
# {premise}
Prefix(:=<http://example.org/scope#>)
Prefix(owl:=<http://www.w3.org/2002/07/owl#>) ...
Ontology(<urn:owl2dl-suite:ontology:ce:w0048>
  Declaration(Class(:A)) ... Declaration(NamedIndividual(:b))
  ClassAssertion(ObjectAllValuesFrom(owl:topObjectProperty :A) :a))

# {conclusion}
Prefix(:=<http://example.org/scope#>) ...
Ontology(<urn:owl2dl-suite:conclusion:B_sub_A>
  Declaration(Class(:A)) Declaration(Class(:B)) SubClassOf(:B :A))
```

**Output tokens (last non-empty line of stdout, first whitespace-delimited token, case-insensitive):**

| `{task}` | Adapter stdout | Recorded answer | Notes |
|---|---|---|---|
| `consistency` | `consistent`, `false`, `not_entailed`, `no` | `consistent` | Premise does **not** entail `⊤ ⊑ ⊥` |
| `consistency` | `inconsistent`, `true`, `entailed`, `yes` | `inconsistent` | Premise entails `⊤ ⊑ ⊥` |
| `entailment` | `true`, `entailed`, `yes` | `entailed` | Premise entails `{conclusion}` |
| `entailment` | `false`, `not_entailed`, `no` | `not_entailed` | Premise does not entail `{conclusion}` |
| `entailment` | `inconsistent` | `inconsistent` | Recorded as given; scored as a `fail` |
| either | `unknown`, `unsupported` | `unsupported` | With exit status 0 or any positive status |
| either | `error`, empty, or unrecognised | `error` | Always recorded as `error` |

**Exit status:** print an answer and exit `0`; for input your reasoner does not support, print `unknown` and exit `1`
(the template does). Any other non-zero exit status, including a crash after printing `true` or `false`, or a
negative status (killed by a signal), is recorded as **`error`**, with the exit code and the first stderr line in
`detail`. A run longer than `--timeout` is recorded as **`timeout`**. Stderr does not alter the verdict when the
process exits `0`; its first non-empty line is saved in the `detail` column of `results.tsv`. In short: `unknown`
or `unsupported` is accepted with exit status `0` or any positive status; an answer word only with `0`. On an
entailment test, the satisfiability questions included, an explicit `inconsistent` is recorded as given and fails
the test; in an answer file of the complete tier it matches only where the expected answer follows from a proved
inconsistency. The template prints a subset of the accepted words; the table lists them all.

**Contributing an adapter.** Start from `adapters/template/adapter_template.py`, keep its contract, and check it on
the ten ontologies of the Quickstart and with `--require-answers`. Open a pull request that adds it as
`adapters/<system>/` with a short README: the system and version it calls, how to install that system, the command
line for `--cmd`, and which of the system's messages it reports as `unknown`. `adapters/` holds the adapters used for
the per-test results as examples.

## Optional Bundled OWL API Runner

To run HermiT 1.4.5.519, Openllet 2.6.5, or JFact 5.0.3 directly through the OWL API (requires Java 21 and Maven 3.9):

```bash
cd src/runner && mvn -q package && cd ../..
./src/runsuite/run-suite --manifest . --reasoner hermit --out results-hermit
```

Supported `--reasoner` values: `hermit`, `openllet`, `jfact` (defaults: no `--heap`, so Java's own default heap, a
quarter of the machine's memory with current JDKs; `--timeout 600`; `--jobs 4`, that many JVMs at once). For heavy
tests use fewer jobs, or give each JVM about the machine's memory divided by the number of jobs, e.g. `--heap 8g`.

## Reading and Re-Checking the Evidence

`results/failures.tsv` lists only the answers that differ from the expected answer (verdict `fail`); tests that ended `unsupported`, `error` or `timeout` are in `results/results.tsv`, and `summary.md` shows at most 50 differences. Each row links to the Vampire output; the paths are relative to the repository root, and the TPTP problem is the same path with `.p` for `.out`:

```tsv
test_id	tier	ontology_id	class_label	question	expected	reasoner_answer	evidence_path
ce-w0048-B_sub_A	counterexample	w0048	O1	B_sub_A	entailed	not_entailed	evidence/counterexample/w0048/B_sub_A.out
```

`results/results.tsv` adds `test_type`, `verdict`, `evidence_status` (`proved` or `model-found`), elapsed `ms`, and `detail`. *Class* (`class_label`) is the group of a minimal example (see "Names in the paper and in the files"); coverage tests show the label `triple-set`, and tests of a manifest written from the complete tier have none (`-` in `summary.md`, empty in `results.tsv`). For such a test `evidence_status` says in words how the evidence was checked, and `evidence_path` is the chain to the dataset record's archive member, `evidence-NN.tar > evidence/evidence-<shard>.tar.xz > problems/scope_NNNNNNN/QQ_<question>.passN.out`; the problem is the member of the same name with `.p` in place of `.passN.out`. `cmd` in the title of `summary.md` names the external-command mode, not the tested system. Join results on `test_id` or on (`ontology_id`, `question`), never on row position.

Excerpt of `evidence/counterexample/w0048/B_sub_A.out` (Vampire refutation proving `:B ⊑ :A`):

```text
% SZS status Unsatisfiable for 04_B_sub_A
% SZS output start Proof for 04_B_sub_A
1. ! [X0] : ($true => c_A(X0)) [input ax_1 "evidence/counterexample/w0048/B_sub_A.p"]
2. ? [X0] : (c_B(X0) & ~c_A(X0)) [input query "evidence/counterexample/w0048/B_sub_A.p"]
...
8. $false [resolution 7,6]
% SZS output end Proof for 04_B_sub_A
```

The **SZS status** line is the provers' standard verdict; an entailment question is the premise plus the negated
conclusion, so `Unsatisfiable` means the conclusion is entailed. A proof is accepted when it has that status and a
complete proof block (its start and end lines); nobody replayed its steps.

### TPTP-to-OWL Symbol Legend

Opening any `.p` input or `.out` proof/model in `evidence/` uses a uniform naming scheme. TPTP is the problem format
of first-order provers; the translation writes FOF (untyped first-order formulas) or, where data values occur, TFF0
(formulas with simple types). Models come from Vampire's finite model building mode (fmb, `-sa fmb`). Why the
translation's six regions of data values and their witness constants neither add nor lose an answer, from the
OWL 2 Direct Semantics, is argued in `docs/data-values-argument.md`.

| TPTP symbol | OWL 2 meaning |
|---|---|
| `c_A`, `c_B` | Classes `:A`, `:B` |
| `p_r`, `p_s` | Object properties `:r`, `:s` |
| `dp_d` | Data property `:d` |
| `i_a`, `i_b` | Named individuals `:a`, `:b` |
| `named(X)` | Named-individual predicate for OWL 2 `HasKey` semantics |
| `dt_integer`, `dt_int_le0`, `dt_int_ge1`, `dt_string`, `dt_def_dt`, `lit_int_0`, `lit_int_1` | Datatypes (`xsd:integer`, integers ≤ 0, integers ≥ 1, `xsd:string`, `:dt`) and integer literals `0`, `1` |
| `'fmb_$i_1'`, `'fmb_obj_1'`, `'fmb_dat_1'`, … | Finite-model domain elements (FOF object, TFF object, and TFF data sorts) printed by Vampire (`-sa fmb`) |

In the proofs, `!` quantifies universally and `?` existentially, `~` is negation, and `$false` is the
contradiction a refutation ends with; `$i` is the sort of individuals and `$o` that of truth values. `sK0`, `sK1`, …
are Skolem symbols: fresh names a step introduces for an object that must exist. The numbers after a rule, as in
`[resolution 7,6]`, are the earlier steps it uses.

### Re-Running the Translator, Model Evaluator, and Unit Tests

All Python tools use the standard library only (Python 3.11+):

```bash
# Re-check all 39,898 printed finite models directly against OWL 2 Direct Semantics (~42 s on Linux; on Windows,
# opening the tens of thousands of small evidence files can take several minutes; it prints its counts at the end)
python3 src/evaluator/model_evaluator.py evaluate --export .

# Translate a Functional-Style Syntax ontology in the suite's fragment to TPTP (FOF/TFF0)
python3 src/translator/owl_to_tptp.py path/to/ontology.ofn consistency

# Run unit tests for the runner, translator, and model evaluator
python3 src/runsuite/test_run_suite.py -v
python3 src/translator/test_owl_to_tptp.py -v
python3 src/evaluator/test_model_evaluator.py -v
```

The Rust bounded enumerator and greedy feature-triple generator live in `src/enumerator/` (requires Rust 1.98+, pinned in `src/enumerator/rust-toolchain.toml`). The grammar, its size measure (one per constructor and per class or data range atom, properties and individuals free, one more for a property chain), the 67 features and the 32 renamings are defined in `src/enumerator/src/scope.rs`; `--scope 4,4,4` means that one axiom has size at most 4, and two or three distinct axioms a total size of at most 4:

```bash
cd src/enumerator
cargo run --release --locked --bin scope -- --scope 4,4,4 --count     # bounded census (2,761,335)
cargo run --release --locked --bin scope -- --covering 3 --count       # coverage tier (3,354 / 47,905)
```

### Verifying the Files

`SHA256SUMS` lists the SHA-256 of every file of the release except itself. Every listed digest must match before
use. On Linux, on macOS with coreutils, or in Git Bash on Windows, from the repository root:

```bash
sha256sum -c --quiet SHA256SUMS && echo "all files match"
```

In Windows PowerShell, which has no `sha256sum`, from the repository root (it prints each file that differs or is
missing, then the count; several minutes for the ~91,300 files it lists):

```powershell
$bad = 0; Get-Content SHA256SUMS | ForEach-Object { $h, $p = $_ -split '\s+\*?', 2; if (-not (Test-Path -LiteralPath $p) -or (Get-FileHash -Algorithm SHA256 -LiteralPath $p).Hash -ne $h) { "FAILED $p"; $bad++ } }; "$bad files differ"
```

## New in v1.1.0

The tests, manifests and evidence of v1.0.0 are unchanged.

**Changed code:**

- The Java runner (`src/runner`: `Scope.java`, `RunManifest.java`) files a reasoner's exception as `unsupported`
  only when its type is the reasoner's or the OWL API's own and says so (a class outside `java.*` named
  `…Unsupported…` or `…AxiomNotInProfile…`); every other exception is `error`. In v1.0.0 it also filed Java's
  generic `java.lang.UnsupportedOperationException`, and any exception whose message contained "unsupported", as
  unsupported. This concerns recorded answers of Openllet only, which are kept as run: its 136,637 `u` lines in the
  dataset record's `answers-reference.tsv.gz` (the record's README says how its scorer reads them) and the 500 to 520
  `unsupported` rows of each of its earlier runs through the runner's Java mode (`per-test-results/openllet/earlier/
  java-mode-*`); all are that generic exception without a message. It does not concern the per-test results of the
  seven systems, which were made through the adapters in `adapters/as-run/`.
- The adapters in `adapters/java/` and `adapters/nrese/` take the time limit (the Java wrapper also the heap) as
  optional parameters, so that `run-suite --timeout` reaches them as `{timeout}`; without them they use the
  runner's defaults (600 s, and no `-Xmx`: Java's own default heap). The files as the first run used them (20 s,
  1,536 MiB) are in `adapters/as-run/`, with their SHA-256 in `per-test-results/PROTOCOL-first-run.md`.
- `adapters/konclude/` holds the second run's Konclude adapters, for its command line and for its OWLlink interface.
  An answer is `unsupported` only when Konclude prints one of eleven of its own messages saying that it skipped,
  ignored or does not support a construct, or when the adapter cannot ask the conclusion; a parse error is an error
  (`per-test-results/PROTOCOL.md`, "What each adapter reports as unsupported"). The first run's adapter, which read a
  looser word list, is in `adapters/as-run/`. The adapter's own safety stop on a Konclude call defaults to 660 s,
  above the runner's default; with a longer `--timeout`, set `KONCLUDE_GUARD_S` above it.
- Which run used which adapters: the first run (`per-test-results/PROTOCOL-first-run.md`) those in `adapters/as-run/`;
  the second run (`per-test-results/PROTOCOL.md`), for Konclude, `adapters/konclude/konclude_adapter_raw.py` (command
  line) and `adapters/konclude/konclude_adapter_owllink.py` (OWLlink); for the Java systems
  `adapters/java-second-run/check.sh` (the first run's adapter with its limits lifted:
  a heap of 18 GiB, the reasoner's own limit 60 s above the call's); for KM and rustdl the released
  adapters, unchanged.
- `run-suite`'s defaults set no limit that decides a test before ten minutes: `--timeout 600` (v1.0.0: `20`), no
  `-Xmx` unless `--heap` is given, so Java's own default heap (v1.0.0: `--heap 1536m`), and no address-space cap
  unless `--mem-mb` is given (v1.0.0: `--mem-mb 2048`); `--jobs 4` is unchanged. The dataset record's
  `answer_file.py` has the same defaults. `test_run_suite.py` tests them.
- `run-suite` (`src/runsuite/run_suite.py`): the summary says how many answers were compared with an expected answer,
  and says so when none was (v1.0.0 printed "No scored failures." even then); `--require-answers` fails a run
  without a compared answer; `--ontologies` and `--limit-ontologies` run a slice of whole ontologies; `{timeout}`
  passes the time limit to the adapter. The verdicts are unchanged. `test_run_suite.py` has a test for each.

**Added:**

- **The complete tier**, as its own dataset record (DOI above): all 2,761,335 ontologies of scope 4,4,4 with the
  status of every question: the expected answer, its kind of evidence and the file that holds it for 30,373,845,
  and `undecided` or `not-asked` for the other 840 (answered by argument in
  `docs/questions-without-finite-witnesses.md`), the scorer, answer writer,
  adapter template and manifest writer described above, Vampire's problem and output and the evaluator's verdict for
  each of the 24,800,295 questions put to the prover, E 3.5.14's verdict on each of the 618,825 proofs, the answers
  of NRESE 0.1.0, NRESE 1.5.0, HermiT and Openllet (including the 120 questions left undecided and all 11,424
  answers a proof or model contradicts), the scripts that recount the complete tier's figures in the paper's table of
  prover outcomes, and a one-command re-check of any single ontology.
- **The first run: per-test results of seven systems under one protocol** (`per-test-results/<system>/results.tsv.gz`: HermiT
  1.4.5.519, Openllet 2.6.5, JFact 5.0.3, NRESE 1.5.0, rustdl at commit `6e576f59`, KM 2.0.2 (Kobayashi-MaRust), and
  Konclude as the released 0.7.0 and at commit `189a00b1`: eight rows, two of them Konclude's), the released runner's
  rows for all 44,669 tests, with `per-test-results/PROTOCOL-first-run.md` (commands, limits, binaries' hashes). These runs
  used the v1.0.0 runner (`src/runsuite/run_suite.py`, SHA-256 `c19af05c…96b531`; `git show
  v1.0.0:src/runsuite/run_suite.py`) and the adapters in `adapters/as-run/`; the current runner and the Java and
  NRESE adapters have changed as "Changed code" above lists, without changing a verdict, and `adapters/konclude/`
  holds the second run's Konclude adapters. For Konclude also the adapter's log, a repeat whole run, a raw run that keeps Konclude's
  output for every test that did not match, and the 0.7.0 runs rescored by the adapter's general rule
  (`tools/rescore_konclude.py`); and for seven tests on which Konclude at commit `8d2f7874` answers differently
  through its command line and its OWLlink interface, every call of both interfaces with its output
  (`per-test-results/konclude-8d2f7874/seven/`). Beside each row, the further runs that the paper's results on the quick core refer to: the repeats (with `per-test-results/changed-tests.tsv`, every test whose outcome changed),
  KM with and without a memory limit, and the runs under earlier protocols it compares with
  (`per-test-results/RUNS.md`), the rows' setup records (`<system>/setup.txt`, `machines/`), and NRESE 1.5.0's
  answers on all 2,761,335 ontologies of the complete tier (`per-test-results/nrese/survey-1.5.0/`).
  `python3 -I tools/recount_outcomes.py --first-run` recounts every cell of these eight rows from these
  files and prints `ALL MATCH` (each cell is coverage tier/minimal examples; *Warned* counts the matches and
  differences that came with a logged warning, so it overlaps the other columns); `python3 -I tools/recount_evaluation.py` recounts the section's other numbers and
  settings; `python3 -I tools/recount_survey.py <record>/answers-nrese-0.1.0.tsv.gz` compares NRESE 1.5.0's answers
  with the dataset record's answers of 0.1.0; and `per-test-results/DETAILS.md` keeps the measured details the paper
  leaves to the release, recounted by `python3 -I tools/recount_details.py`.
- **Per-test results of the second run** (`per-test-results/second-run/`, protocol in `per-test-results/PROTOCOL.md`),
  with every attempt per test: HermiT, JFact and KM (300 s per call, alone), rustdl and Openllet (ten minutes,
  15 calls side by side) and NRESE (`per-test-results/second-run/<system>/`), recounted by
  `python3 -I tools/recount_second_run.py [<system>]`, and Konclude at commit `8d2f7874` through its command
  line and through its OWLlink interface (`per-test-results/second-run/konclude-8d2f7874/`), recounted by
  `python3 -I tools/recount_second_run_konclude.py`. These rows are the paper's table of outcomes per test, Konclude's
  by its command line; `python3 -I tools/recount_outcomes.py` counts that table from the rows' cells (*Warned* by the
  rule of `per-test-results/PROTOCOL-first-run.md`, "Warned") and prints `ALL MATCH`. The first-run time-outs of JFact, KM and Openllet ran
  again in their time-out populations and a watch without a deadline (`per-test-results/second-run/README.md`),
  recounted by `python3 -I tools/recount_timeout_populations.py`; KM's matches include 78 answers of the watch, one
  attempt each. Konclude 0.7.0's row of the second run, in two
  readings of its failed processing steps and made in phases of its own form (`per-test-results/second-run/konclude-0.7.0/`,
  its README), is recounted by `python3 -I tools/recount_second_run_konclude_070.py`, its 103 over-share tests also
  by `python3 -I tools/recount_konclude_070_overshare.py`.
  `python3 -I tools/recount_shared_answers.py` recounts from the attempts that HermiT, Openllet and JFact gave
  the same answers on the 218 tests of `docs/derivations-218.tsv` and the ten of `docs/derivations-10.tsv` in
  each attempt of the second run.
- **A second prover on the refutations** (`evidence/e-prover/`): E 3.5.14 on the same 4,771 problems, unchanged,
  reported 4,767 unsatisfiable and none satisfiable; the other four, coverage tests of `c2854`, ended without a
  verdict after E used 19 GiB (Vampire's refutations of them have 6 to 8 steps). Of 300 model-backed problems (seed
  20261212) it reported 294 satisfiable, none unsatisfiable, and left six undecided. Its limits were 60 s, then 300 s
  for the problems left undecided, and `--memory-limit=1536` within 2,048 MB of address space; at that limit five
  problems stayed undecided, and these five ran again without a memory limit of E's own under a 19 GiB
  address-space cap, one hour each (`evidence/e-prover/README.md`, `evidence/e-prover/runs/open5/`).
  E was given the translated problems only: it checks the verdict, not the translation or Vampire's proof steps.
  `python3 -I tools/recount_eprover.py` recounts these numbers and draws the 300 controls again from the seed.
- **Two saturation provers on the questions without finite witnesses** (`evidence/saturation/`): Vampire 5.1.2 in
  its default mode and E 3.5.14 under a complete strategy, one hour per problem, on the translated problems of
  the 133 questions (126 distinct ontology–question pairs, 94 distinct problem files). E ended with a saturated
  set on all 94 problems (133 questions); Vampire on 90 (121 questions), and on the other four it reached the
  memory limit we set for it, 3,600 MB with eight problems at once and again 14,000 MB alone. Recounted by
  `python3 -I tools/recount_saturation.py`; the docs page gives the results in words.
- **The translation checked against the W3C's approved OWL 2 DL cases** (`evidence/w3c-check/`): of the 266 approved
  OWL 2 DL cases of the W3C OWL 2 conformance suite (350 test rows), the unchanged translation expresses 166 rows,
  and on 158 of them the prover's verdict equals the Working Group's answer (51 of these backed by a printed model
  the suite's evaluator could not read); 8 stay open (satisfiable without a printed model), and none disagrees. A
  row is one W3C test type of a case. A second population, premises with anonymous individuals read as fresh
  constants, is kept apart: 90 rows, 88 agree, 2 open. `evidence/w3c-check/README.md` gives both, the reasons for the
  65 cases outside the grammar (`reasons.tsv`), and `recount.py`.
- **Written derivations** (`docs/derivations-218.md`, `docs/derivations-218.tsv`) from the OWL 2 Direct Semantics
  for the 218 tests on 217 minimal ontologies where HermiT, Openllet and JFact give the same answer and a proof
  contradicts it (the paper's section on the answers that three systems share and a proof contradicts), and (`docs/derivations-10.{md,tsv}`)
  for ten more tests outside the 218 on which HermiT, Openllet and JFact share an answer a proof contradicts: the
  consistency tests of seven minimal examples and three coverage tests.
- **Answers to the questions without finite witnesses** (`docs/questions-without-finite-witnesses.md`, the paper's
  section on infinite models and countermodels): the 840 questions of the complete tier without an expected answer
  (120 `undecided`, 720 `not-asked`) and the 13 undecided questions of the quick core. For each of these 133 put to
  the prover the answer over all models differs from the answer over finite models, so no refutation and no finite
  witness can exist; a prover's "satisfiable" status alone does not count as evidence. The page gives each answer
  with an argument from the OWL 2 Direct Semantics, by ontology and question; `docs/questions-without-finite-witnesses.tsv`
  lists the 94 ontologies with all eleven answers, and `python3 -I docs/build_questions_table.py <record> manifests
  out.tsv` rebuilds it. These answers are not added to the record's `expected-answers.tsv.gz` or to the scored
  manifests.
- **The argument on data values** (`docs/data-values-argument.md`): the paper's argument, in its own words, that the
  translation's six regions of data values and their witness constants neither add nor lose an answer (Theorem DS1
  of the Direct Semantics, the OWL 2 datatype map, the copy of a printed model).
- **The grammar, the translation and the groups in prose** (`docs/grammar.md`, `docs/translation.md`,
  `docs/derivations-groups.md`): the grammar that `src/enumerator/src/scope.rs` defines, with the limits on
  operands, the renamings and the two readings of the restriction on simple roles; the first-order translation with the
  argument that fixing the named elements of keys changes no answer, the outputs that count as evidence and the
  passes of both prover runs; and a derivation from the Direct Semantics for the example of each of the 14 groups
  of minimal examples, with the counts of the groups and an observation on the example of group H5.
- **The 286 unscored questions, broken down** (the paper's description of the quick core's format and contents;
  `tools/recount_scored_set.py`, from `manifests/` and `evidence/`):
  172 closed questions (in the paper's table of prover outcomes before scoring, the consistency questions whose
  model was printed for another question: 2 coverage, 170 minimal), whose ontologies each contribute ten
  non-entailment tests with checked countermodels (1,720); 13 undecided questions (6 coverage, 7 minimal: nine
  consistency questions and four entailment questions); the consistency question of `c2413`, whose proof of
  inconsistency we set aside because the archived NRESE run had timed out on it; and 100 entailment questions not put
  to the prover, the ten of each of the nine ontologies whose consistency is undecided and of `c2413`. NRESE 1.5.0's
  and HermiT's runs over the 286 under the protocol above are in `per-test-results/{nrese,hermit}/observations/`.
  The same script recounts the scored tests by tier and type against `summary.tsv`.
- **A stricter reading of OWL 2 DL** (the paper's description of the complete tier and the paper's section on the answers that three systems share and a proof contradicts; `tools/recount_legality.py <record>`): the simplicity check applied to every
  object property inside a number or self restriction, fillers included, a stricter reading of the Structural
  Specification's Section 11.2 than SROIQ's or the OWL API checker's. Under it 165 of the 8,814 ontologies of the
  complete tier on which the three reasoners' answers differ are excluded and 8,649 remain (from the dataset record),
  no example of group O10, and 212 of the 218 tests of `docs/derivations-218.tsv` (191 without a property chain).
  Report the reading you use.
- **The classifier behind the class labels** (`tools/groups/`): `discrepancies.py` and `refine.py` as they ran,
  with the answer codes that made each of the 2,491 minimal ontologies an example (`witness-answers.tsv`).
  `python3 -I tools/groups/recount_groups.py` classifies every minimal ontology again, checks its result against
  the manifests' `suite:classLabel`, and recounts the paper's groups table (groups H1–O11, 2,708 memberships of
  2,491 examples; the paper's section on disagreements by construct).
  It uses their `cause()` and `refined()`; their own command lines read the search's working files, which are not
  shipped.

## Scope and Limits

- Small inputs only: 1–3 axioms with sizes adding up to at most 4 in the minimal examples, 3–6 axioms in the coverage tier, including constructs (`owl:topObjectProperty`, `HasKey` over non-simple/universal properties, bottom properties) that real ontologies rarely use.
- Three base datatypes (`rdfs:Literal`, `xsd:integer`, `xsd:string`), integer literals `0` and `1`, and `minInclusive`/`maxInclusive` facets; no anonymous individuals, annotations, or unqualified cardinalities.
- Expected answers rely on our own first-order translation (`src/translator/owl_to_tptp.py`), checked against the W3C's approved cases where they fit the grammar (`evidence/w3c-check/`). All 39,898 printed finite models are independently re-checked against OWL 2 Direct Semantics by `src/evaluator/model_evaluator.py`; the 4,771 tests resting on printed refutations are checked by Vampire 5.1.2 and, as a check on the prover's verdict (not on the translation or the proof steps), by E 3.5.14, which reported 4,767 of them unsatisfiable; the other four, of `c2854`, ended without a verdict after E used 19 GiB (`evidence/e-prover/`). In the complete tier, every model is re-checked by the same evaluator, and E 3.5.14 reported each of its 618,825 refuted problems unsatisfiable, again a check on the verdict only.

## Licences

| Scope | Licence | Text |
|---|---|---|
| Test manifests, counts, and proof/model evidence (`manifests/`, `evidence/`, `summary.tsv`) | **CC BY 4.0** | `LICENSE-DATA` |
| Per-test results, E prover results, saturation results and derivations (`per-test-results/`, `evidence/e-prover/`, `evidence/saturation/`, `docs/`) | **CC BY 4.0** | `LICENSE-DATA` |
| Runner, translator, evaluator, and enumerator code (`src/`), adapters and tools (`adapters/`, `tools/`, `docs/build_questions_table.py`, `evidence/e-prover/scripts/`, `evidence/e-prover/runs/open5/run_open5.py`, `evidence/saturation/scripts/`, `evidence/w3c-check/recount.py`, `evidence/w3c-check/code/`) | **MIT OR Apache-2.0** | `LICENSE-MIT`, `LICENSE-APACHE` |

The files under `evidence/<tier>/` are outputs of running Vampire 5.1.2 on the accompanying `.p` inputs; those under `evidence/e-prover/runs/` are E 3.5.14's, those under `evidence/saturation/runs/` Vampire 5.1.2's and E 3.5.14's, and the archives `per-test-results/konclude-*/raw-run/raw-nonmatch.tar.gz` hold Konclude's. The case names in `evidence/w3c-check/` are those of the W3C OWL 2 conformance test cases.

## Versioning, Maintenance, and Disputed Answers

- Releases follow semantic versioning (`v1.x.y`). Published Zenodo releases are immutable; corrections and additions are published as new versioned releases with their own DOI rather than mutating past manifests.
- If you believe an expected answer, translation rule, or evidence file is wrong, please open a GitHub issue naming the `test_id` and `evidence_path`; for the complete tier, name the dataset record's DOI, the ontology's number, the question and the archive member (the record's README gives an example). Confirmed errors are documented in the changelog and moved out of the scored gold manifests (or corrected with fresh evidence) in the next release.

## How to Cite

Citation metadata is provided in `CITATION.cff`.

- **Version `v1.1.0` archival DOI:** [`10.5281/zenodo.25330667`](https://doi.org/10.5281/zenodo.25330667)
- **Version `v1.0.0` archival DOI:** [`10.5281/zenodo.25087634`](https://doi.org/10.5281/zenodo.25087634)
- **The complete tier (dataset record):** [`10.5281/zenodo.25315194`](https://doi.org/10.5281/zenodo.25315194)
- **Concept DOI (all versions):** [`10.5281/zenodo.25087633`](https://doi.org/10.5281/zenodo.25087633)
