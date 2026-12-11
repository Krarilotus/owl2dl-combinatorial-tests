# owl2dl-combinatorial-tests

`owl2dl-combinatorial-tests` provides small OWL 2 DL conformance tests in the W3C OWL 2 Conformance Test Case format (Direct Semantics, OWL 2 DL species, Functional-Style Syntax), paired with independent first-order proof and finite-model evidence and a one-command runner (`run-suite`). The tests come in two tiers. Tier one, the minimal tests, holds 2,491 subset-minimal ontologies on which reasoners disagreed, drawn from a complete enumeration of every legal ontology of a small stated grammar up to three axioms and size four, counted modulo renaming: 2,761,335 ontologies. Tier two, the triple set, holds 3,354 ontologies of three to six axioms, each axiom of size at most four, chosen by a greedy generator without asking any reasoner, in which every triple of 67 features co-occurs at least once (all 47,905 triples).

## Contents and Counts

- **Scored tests (`manifests/gold-counterexample.ofn` and `manifests/gold-coverage.ofn`):** **44,669** tests with independent evidence (`proved` or `model-found`):
  - **16,714** in `manifests/gold-counterexample.ofn` (`counterexample` tier; 2,491 minimal ontologies; 1,270 `ConsistencyTest`, 1,044 `InconsistencyTest`, 2,322 `PositiveEntailmentTest`, 12,078 `NegativeEntailmentTest`);
  - **27,955** in `manifests/gold-coverage.ofn` (`coverage` tier; 3,354 triple-set ontologies; 2,459 `ConsistencyTest`, 890 `InconsistencyTest`, 515 `PositiveEntailmentTest`, 24,091 `NegativeEntailmentTest`).
- **Unscored observations (`manifests/observations.ofn`):** **286** entries without independent evidence (**247** `counterexample`, **39** `coverage`). Reasoner agreement never promotes an entry to the gold manifests.
- **Evidence (`evidence/`):** 44,669 proof/model outputs (`evidence/<tier>/<ontology_id>/<question>.out`, referenced by relative `suite:evidencePath` in `manifests/gold-counterexample.ofn` and `manifests/gold-coverage.ofn`) alongside their 44,669 companion TPTP problem files (`evidence/<tier>/<ontology_id>/<question>.p`).
- **Inventory and checksums:** `summary.tsv` (tab-separated counts by `section`, `tier`, `manifest`, `category`, `count`) and `SHA256SUMS` (`sha256sum -c SHA256SUMS`).
- **Runner (`src/runsuite/` and `src/runner/`):** Python 3.11+ CLI (`run-suite`, standard library only) plus optional Maven/Java OWL API runner sources.

### Conclusion-Axiom Shapes

Every entailment test (`PositiveEntailmentTest` / `NegativeEntailmentTest`) has one logical axiom in its conclusion (or non-conclusion) ontology over the named entities (`:A`, `:B`, `:a`, `:b`) and `owl:Thing`/`owl:Nothing`:

- `SubClassOf`: `SubClassOf(:A owl:Nothing)`, `SubClassOf(:B owl:Nothing)`, `SubClassOf(:A :B)`, `SubClassOf(:B :A)`, `SubClassOf(owl:Thing :A)`, `SubClassOf(owl:Thing :B)`
- `ClassAssertion`: `ClassAssertion(:A :a)`, `ClassAssertion(:B :a)`, `ClassAssertion(:A :b)`, `ClassAssertion(:B :b)`

Consistency and inconsistency tests carry no conclusion ontology in the manifest; in `--cmd` mode `{conclusion}` receives `SubClassOf(owl:Thing owl:Nothing)` (W3C Conformance Appendix inconsistent ontology).

## Quickstart (Three Commands)

Running an external command-line reasoner via `--cmd` requires **Python 3.11+ only** (standard library only; no Java or Maven). On Linux, `prlimit` (`util-linux`) enforces the 2 GB virtual-memory cap automatically when present. All commands run from the `owl2dl-combinatorial-tests` root directory:

```bash
# 1. Enter the package root (skip building src/runner when using --cmd)
cd owl2dl-combinatorial-tests

# 2. Run any command-line reasoner (use `python3 src/runsuite/run_suite.py` if +x is lost)
./src/runsuite/run-suite --manifest . --cmd 'my-reasoner --premise {premise} --conclusion {conclusion}' --out results

# 3. Inspect totals, failures, and the linked evidence file for any failure
cat results/summary.md && head -n 20 results/failures.tsv
```

**Options:** `--jobs N` (parallel workers; default `4`), `--timeout S` (seconds per test/ontology; default `20`), `--observations` (also run `manifests/observations.ofn` as unscored `observation` rows), `--mem-mb M` (virtual-memory cap in MB via `prlimit` on Linux for `--cmd`; default `2048`, `0` disables). A progress line is printed to stderr every 1,000 tests.

**`--cmd` output convention and precedence:**
- Optional placeholder `{task}` expands to `consistency` or `entailment`.
- The runner reads the **last non-empty line of stdout** (first token, case-insensitive): `true`/`entailed`/`yes` (or `inconsistent` for consistency), `false`/`not_entailed`/`no` (or `consistent`), `unknown`/`unsupported` (recorded as `unsupported`), or `error`.
- **Exit-code precedence:** A recognised stdout token takes precedence over a non-zero exit status (printing `unknown` and exiting non-zero is recorded as `unsupported` with the exit code in `detail`). A non-zero exit is recorded as `error` only when stdout is empty or unrecognised.
- **Stderr warnings:** The verdict is decided from stdout only. When a reasoner exits 0 with a recognised answer and writes to stderr, the verdict is unchanged and the first non-empty stderr line is preserved in `detail` in `results.tsv`.

**Optional bundled OWL API runner** (requires Java 21 and Maven 3.9):
```bash
cd src/runner && mvn -q package && cd ../..
./src/runsuite/run-suite --manifest . --reasoner hermit --out results-hermit
```
Supported `--reasoner` values: `hermit`, `openllet`, `jfact` (default `--heap 1536m`, `--timeout 20`, `--jobs 4`).

## Example Failure Report

Each failure in `results/failures.tsv` names the test id, tier, ontology id, class label, question, expected answer, reasoner answer, and relative path to its proof or finite model inside `evidence/`. Real excerpt of `failures.tsv`:

```tsv
test_id	tier	ontology_id	class_label	question	expected	reasoner_answer	evidence_path
ce-w0048-B_sub_A	counterexample	w0048	O1	B_sub_A	entailed	not_entailed	evidence/counterexample/w0048/B_sub_A.out
```

The matching row in `results/results.tsv` also records the W3C test type, evidence status (`proved` or `model-found`), elapsed milliseconds, and `detail`:

```tsv
test_id	tier	ontology_id	class_label	question	test_type	expected	reasoner_answer	verdict	evidence_status	evidence_path	ms	detail
ce-w0048-B_sub_A	counterexample	w0048	O1	B_sub_A	PositiveEntailmentTest	entailed	not_entailed	fail	proved	evidence/counterexample/w0048/B_sub_A.out	5	
```

Opening `evidence/counterexample/w0048/B_sub_A.out` (and its companion problem `evidence/counterexample/w0048/B_sub_A.p`) shows the full first-order refutation (`SZS status Unsatisfiable`).

## Limits

The suite covers only small inputs, including constructs that real ontologies rarely contain, and its checks rely on our own first-order translation.

## Licences

- **Data, tests, manifests, and evidence (`manifests/`, `evidence/`, `summary.tsv`):** Creative Commons Attribution 4.0 International (**CC BY 4.0**), full legal text in `LICENSE-DATA`.
- **Runner and build code (`src/`):** dual-licensed under **MIT OR Apache-2.0**, full texts in `LICENSE-MIT` and `LICENSE-APACHE`.
- The evidence files under `evidence/` are outputs of running the prover Vampire 5.1.2.

## How to Cite

Please cite `owl2dl-combinatorial-tests` using the metadata in `CITATION.cff` (version `1.0.0`, DOI: `DOI-AFTER-ZENODO`).
