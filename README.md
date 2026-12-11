# owl2dl-combinatorial-tests

[![DOI](https://zenodo.org/badge/github/1492453920.svg)](https://doi.org/10.5281/zenodo.25087633)

Small OWL 2 DL conformance tests in the W3C OWL 2 Conformance Test Case format (Direct Semantics, Functional-Style Syntax), whose expected answers depend on no DL reasoner. Every scored answer is backed by a first-order proof or finite model from Vampire 5.1.2, produced through the translator shipped in this repository, and all 39,898 printed finite models are re-checked directly against OWL 2 Direct Semantics by the bundled independent evaluator.

## Two Tiers and Counts

The suite contains **5,845** small OWL 2 DL ontologies yielding **44,669** scored tests and **286** unscored observations:

| Tier | Manifest | Ontologies | How they were built | Scored tests | Unscored obs. |
|---|---|---:|---|---:|---:|
| **Triple set** (`coverage`) | `manifests/gold-coverage.ofn` | 3,354 | 3–6 axioms (size ≤ 4), chosen without asking any reasoner so every three of 67 grammar features occur together at least once (all 47,905 triples) | **27,955** | 39 |
| **Minimal disagreements** (`counterexample`) | `manifests/gold-counterexample.ofn` | 2,491 | Subset-minimal ontologies on which reasoners disagreed in a complete enumeration of a small stated grammar (up to 3 axioms, size ≤ 4; 2,761,335 ontologies modulo renaming) | **16,714** | 247 |
| **Total** | both manifests (+ `observations.ofn`) | **5,845** | Only assertions with a printed proof or printed finite model are scored | **44,669** | **286** |

Breakdown by W3C test type (also in `summary.tsv`):

| Tier | `ConsistencyTest` | `InconsistencyTest` | `PositiveEntailmentTest` | `NegativeEntailmentTest` | Scored total |
|---|---:|---:|---:|---:|---:|
| `coverage` (triple set) | 2,459 | 890 | 515 | 24,091 | **27,955** |
| `counterexample` (minimal) | 1,270 | 1,044 | 2,322 | 12,078 | **16,714** |
| **Total** | **3,729** | **1,934** | **2,837** | **36,169** | **44,669** |

*Unscored observations (`manifests/observations.ofn`, 286 entries) hold cases where the prover returned `Satisfiable` without printing a finite model or timed out; reasoner agreement never promotes an entry into the scored manifests.*

## Repository Layout and Size

> **Clone / disk size note:** the repository contains ~89,375 files (**~43 MiB** git clone, **~840 MiB** unpacked, mostly small `.p` and `.out` evidence files). On Windows or slow filesystems, cloning or running `git status` can take a minute.

```text
owl2dl-combinatorial-tests/
├── manifests/
│   ├── gold-coverage.ofn         # 27,955 scored tests (triple set, ~70 MiB)
│   ├── gold-counterexample.ofn   # 16,714 scored tests (minimal disagreements, ~36 MiB)
│   └── observations.ofn          # 286 unscored observations
├── evidence/<tier>/<oid>/<q>.{p,out}  # 44,669 TPTP inputs + Vampire proofs/models
├── src/
│   ├── runsuite/                 # Python 3.11+ stdlib CLI runner (run-suite) + tests
│   ├── runner/                   # Optional Java 21 / Maven OWL API runner (HermiT, Openllet, JFact)
│   ├── translator/               # OWL 2 Functional-Style Syntax -> TPTP translator + tests
│   ├── evaluator/                # Independent OWL 2 Direct Semantics finite-model evaluator + tests
│   └── enumerator/               # Rust bounded enumerator and greedy feature-triple generator
├── summary.tsv                   # Machine-readable counts by tier, test type, and class label
├── SHA256SUMS                    # Checksums for all shipped files (`sha256sum -c SHA256SUMS`)
├── CITATION.cff / .zenodo.json   # Citation and archival metadata
└── LICENSE / LICENSE-DATA / LICENSE-MIT / LICENSE-APACHE
```

## Quickstart

Running any external command-line reasoner requires **Python 3.11+ only** (standard library only; no Java or Maven). On Linux, `prlimit` (`util-linux`) enforces a 2 GiB virtual-memory cap by default when available.

```bash
cd owl2dl-combinatorial-tests

# 1. Start with the smaller minimal-disagreement tier (16,714 tests)
./src/runsuite/run-suite \
  --manifest manifests/gold-counterexample.ofn \
  --cmd 'my-reasoner --premise {premise} --conclusion {conclusion}' \
  --out results-minimal

# 2. Run all 44,669 scored tests (passing the repo root loads both gold manifests)
./src/runsuite/run-suite \
  --manifest . \
  --cmd 'my-reasoner --premise {premise} --conclusion {conclusion}' \
  --out results

# 3. Inspect totals and failures (with linked proof/model paths)
cat results/summary.md && head -n 20 results/failures.tsv
```

*(If executable bits are not preserved, invoke `python3 src/runsuite/run_suite.py` instead of `./src/runsuite/run-suite`.)*

### Using `run-suite` in CI

By default, `run-suite` exits `0` after writing `summary.md`, `results.tsv`, and `failures.tsv` so benchmark runs finish and write full reports. Pass **`--fail-on-fail`** (alias **`--ci`**) in CI to exit `1` whenever any scored test records `fail`, `error`, or `timeout`:

```bash
./src/runsuite/run-suite --manifest . --fail-on-fail \
  --cmd 'my-reasoner --premise {premise} --conclusion {conclusion} --task {task}' \
  --out results
```

**Options:** `--jobs N` (parallel workers; default `4`), `--timeout S` (seconds per test/ontology; default `20`), `--mem-mb M` (Linux `prlimit` cap in MiB; default `2048`, `0` disables), `--observations` (also run `manifests/observations.ofn` as unscored `observation` rows), `--fail-on-fail` / `--ci` (exit `1` on any scored `fail`, `error`, or `timeout`).

## Writing a `--cmd` Adapter

For each test, `run-suite` writes two temporary Functional-Style Syntax files (`premise.ofn` and `conclusion.ofn`) and substitutes `{premise}`, `{conclusion}`, and optional `{task}` (`consistency` or `entailment`).

- **Premise vocabulary:** every premise declares `:A`, `:B`, `:r`, `:s`, `:d`, `:a`, `:b` (and `:dt` when a `DatatypeDefinition` is present) under prefix `:=<http://example.org/scope#>`.
- **Conclusion shapes:** entailment tests contain one logical axiom in `conclusion.ofn`—one of six `SubClassOf` forms (`:A ⊑ ⊥`, `:B ⊑ ⊥`, `:A ⊑ :B`, `:B ⊑ :A`, `⊤ ⊑ :A`, `⊤ ⊑ :B`) or four `ClassAssertion` forms (`:A(:a)`, `:B(:a)`, `:A(:b)`, `:B(:b)`).
- **Consistency tests:** `conclusion.ofn` receives the W3C Conformance Appendix inconsistent ontology `SubClassOf(owl:Thing owl:Nothing)`, which is entailed if and only if the premise is inconsistent.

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
| either | `unknown`, `unsupported` | `unsupported` | Intentional non-zero exit (`rc > 0`) keeps `unsupported` |
| either | `error`, empty, or unrecognised | `error` | Always recorded as `error` |

**Exit-code and crash policy:**
- Any non-zero exit status—including a crash after printing `true` or `false`—is recorded as **`error`**, except when the adapter explicitly prints `unknown`/`unsupported` and exits with a positive status code (`rc > 0`), which is recorded as **`unsupported`** with the exit code in `detail`.
- Stderr does not alter the verdict when the process exits `0`; the first non-empty stderr line is saved in the `detail` column of `results.tsv`.

## Optional Bundled OWL API Runner

To run HermiT 1.4.5.519, Openllet 2.6.5, or JFact 5.0.3 directly through the OWL API (requires Java 21 and Maven 3.9):

```bash
cd src/runner && mvn -q package && cd ../..
./src/runsuite/run-suite --manifest . --reasoner hermit --out results-hermit
```

Supported `--reasoner` values: `hermit`, `openllet`, `jfact` (defaults: `--heap 1536m`, `--timeout 20`, `--jobs 4`).

## Reading and Re-Checking the Evidence

Each row in `results/failures.tsv` links directly to the Vampire output and TPTP problem file:

```tsv
test_id	tier	ontology_id	class_label	question	expected	reasoner_answer	evidence_path
ce-w0048-B_sub_A	counterexample	w0048	O1	B_sub_A	entailed	not_entailed	evidence/counterexample/w0048/B_sub_A.out
```

`results/results.tsv` adds `test_type`, `verdict`, `evidence_status` (`proved` or `model-found`), elapsed `ms`, and `detail`.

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

### TPTP-to-OWL Symbol Legend

Opening any `.p` input or `.out` proof/model in `evidence/` uses a uniform naming scheme:

| TPTP symbol | OWL 2 meaning |
|---|---|
| `c_A`, `c_B` | Classes `:A`, `:B` |
| `p_r`, `p_s` | Object properties `:r`, `:s` |
| `dp_d` | Data property `:d` |
| `i_a`, `i_b` | Named individuals `:a`, `:b` |
| `named(X)` | Named-individual predicate for OWL 2 `HasKey` semantics |
| `dt_integer`, `dt_int_le0`, `dt_int_ge1`, `dt_string`, `dt_def_dt`, `lit_int_0`, `lit_int_1` | Datatypes (`xsd:integer`, integers ≤ 0, integers ≥ 1, `xsd:string`, `:dt`) and integer literals `0`, `1` |
| `'fmb_$i_1'`, `'fmb_obj_1'`, `'fmb_dat_1'`, … | Finite-model domain elements (FOF object, TFF object, and TFF data sorts) printed by Vampire (`-sa fmb`) |

### Re-Running the Translator, Model Evaluator, and Unit Tests

All Python tools use the standard library only (Python 3.11+):

```bash
# Re-check all 39,898 printed finite models directly against OWL 2 Direct Semantics (~42 s)
python3 src/evaluator/model_evaluator.py evaluate --export .

# Translate a Functional-Style Syntax ontology in the suite's fragment to TPTP (FOF/TFF0)
python3 src/translator/owl_to_tptp.py path/to/ontology.ofn consistency

# Run unit tests for the runner, translator, and model evaluator
python3 src/runsuite/test_run_suite.py -v
python3 src/translator/test_owl_to_tptp.py -v
python3 src/evaluator/test_model_evaluator.py -v

# Verify file integrity
sha256sum -c SHA256SUMS
```

The Rust bounded enumerator and greedy feature-triple generator live in `src/enumerator/` (requires Rust 1.98+, pinned in `src/enumerator/rust-toolchain.toml`):

```bash
cd src/enumerator
cargo run --release --locked --bin scope -- --scope 4,4,4 --count     # bounded census (2,761,335)
cargo run --release --locked --bin scope -- --covering 3 --count       # triple set (3,354 / 47,905)
```

## Scope and Limits

- Small inputs only: 1–3 axioms of size ≤ 4 in the minimal-disagreement tier, 3–6 axioms of size ≤ 4 in the triple set, including constructs (`owl:topObjectProperty`, `HasKey` over non-simple/universal properties, bottom properties) that real ontologies rarely use.
- Three base datatypes (`rdfs:Literal`, `xsd:integer`, `xsd:string`), integer literals `0` and `1`, and `minInclusive`/`maxInclusive` facets; no anonymous individuals, annotations, or unqualified cardinalities.
- Expected answers rely on our own first-order translation (`src/translator/owl_to_tptp.py`). All 39,898 printed finite models are independently re-checked against OWL 2 Direct Semantics by `src/evaluator/model_evaluator.py`; the 4,771 tests resting on printed refutations are checked only by Vampire 5.1.2.

## Licences

| Scope | Licence | Text |
|---|---|---|
| Test manifests, counts, and proof/model evidence (`manifests/`, `evidence/`, `summary.tsv`) | **CC BY 4.0** | `LICENSE-DATA` |
| Runner, translator, evaluator, and enumerator code (`src/`) | **MIT OR Apache-2.0** | `LICENSE-MIT`, `LICENSE-APACHE` |

The files under `evidence/` are outputs of running Vampire 5.1.2 on the accompanying `.p` inputs.

## Versioning, Maintenance, and Disputed Answers

- Releases follow semantic versioning (`v1.x.y`). Published Zenodo releases are immutable; corrections and additions are published as new versioned releases with their own DOI rather than mutating past manifests.
- If you believe an expected answer, translation rule, or evidence file is wrong, please open a GitHub issue naming the `test_id` and `evidence_path`. Confirmed errors are documented in the changelog and moved out of the scored gold manifests (or corrected with fresh evidence) in the next release.

## How to Cite

Citation metadata is provided in `CITATION.cff`.

- **Version `v1.0.0` archival DOI:** [`10.5281/zenodo.25087634`](https://doi.org/10.5281/zenodo.25087634)
- **Concept DOI (all versions):** [`10.5281/zenodo.25087633`](https://doi.org/10.5281/zenodo.25087633)
