# Details of the paper's results on the quick core that the paper leaves to the release

That section and its table of outcomes per test are shorter than the measurements behind them; the section
points here for the warnings, the errors' causes and the outcomes of Konclude's key tests. This page keeps the measured
details, each with the file it comes from. `python3 -I tools/recount_details.py` and
`python3 -I tools/recount_evaluation.py` (its lines marked `DETAILS`), run from the repository root, recount every
number here from `manifests/` and `per-test-results/` alone and each print `ALL MATCH`. [RUNS.md](RUNS.md) says
which run each folder holds.
Settings of a run that its files cannot show are marked *setting*; [PROTOCOL-first-run.md](PROTOCOL-first-run.md) states them with the
binaries' hashes.

## Konclude

**Build and settings.**
- 0.7.0 is the developers' release binary, build 1138. Every output of the raw run that reached Konclude's banner
  prints "Version v0.7.0-1138 - 500e11d9 (Jun 19 2021)" (`konclude-0.7.0/raw-run/raw-nonmatch.tar.gz`; recount line
  "build banners").
- `189a00b1` was built from that commit with GCC 13.3 and Qt 5.15 (*setting*). Its banner reads "Version
  v0.7.0-1139 - 867b65da (Dec 15 2026)", the repository's fixed revision string and the build date
  (`konclude-189a00b1/raw-run/raw-nonmatch.tar.gz`).
- One worker thread (`-w 1`): every output that got that far reports "initialized with 1 processing unit(s)"
  (recount line "processing units"); `adapters/as-run/konclude_adapter.py`, lines 238–244.
- Eight questions at a time, under a CPU quota of 8 and 18 GiB per container shared by the eight (*setting*).
- The adapter is a Python program that starts one Konclude process per question: `consistency` for a consistency
  question, `classification` for a subclass question, `realisation` for a membership question
  (`adapters/as-run/konclude_adapter.py`, header and lines 236–244).

The 0.7.0 row of the first run's table of outcomes per test and every 0.7.0 number below are scored by the adapter's general rule
(`konclude-0.7.0/results-rescored.tsv.gz`, PROTOCOL-first-run.md "Scoring: the general rule"); the files as run read the
2,929 calls with step-failed lines as answers.

**Calls under the rule.** At 0.7.0, 2,929 calls of the table's run printed "'<step>' processing step failed."
`{error}` lines beside a report that the premise is inconsistent: 2,879 minimal and 50 coverage, all on premises the
expected answers make consistent. They are Errors. Read as answers, as the adapter as run did, 2,925 would differ and
four would match. The repeat run has 2,929 such calls, the raw run 2,930; `189a00b1` has none (recount lines
"calls under the rule").

**Errors.** At 0.7.0 the 4,151 errors are the 2,929 calls under the rule, 1,218 processes ended by a segmentation
fault and 4 killed; at `189a00b1` all 135 are processes ended by a signal, 122 by segmentation fault and 13 killed
(`konclude-*/adapter-log.tsv.gz`, column `rc`: −11 and −9; recount line "errors by cause"). Who sent the kills was
not determined.

**Keys.** 18,223 tests have a key (`HasKey`) in the premise: 2,776 minimal and 15,447 coverage (`manifests/`).
- At 0.7.0 no logged line of either whole run mentions keys, so those answers are scored: 17,687 match, 245 differ,
  2 unsupported, 97 time-out, 192 error (20 of the calls under the rule have a key; as run, 265 differ and 172 error).
- At `189a00b1` Konclude logs that it skips each key: 18,139 of those tests are unsupported, 54 ended in an error
  and 30 in a time-out; none is a match or a difference.

**Repeat runs.** At 0.7.0 46 tests changed outcome, on 25 ontologies, one of them between match and
difference; at `189a00b1` 52 tests on 41 ontologies, none of them between match and difference
(the table run against `repeat/`, verdict and answer per test; at 0.7.0 both rescored, which gives the same 46 as the
files as run). The raw run keeps the outcome of 44,637 tests at 0.7.0 (rescored) and 44,617 at `189a00b1`.

## Openllet

Of Openllet's 10,724 minimal differences, the groups O1–O3 of the paper's groups table hold 8,656 (with the examples also in H1 or
H2), and one ontology contributes up to eleven (`openllet/results.tsv.gz`, column `class_label`).

Openllet timed out on 262 minimal tests. Run again in a fresh JVM per question with Openllet's own limit at 60 s
(`openllet/fresh-jvm-60s/`), 218 of them stayed without an answer: 207 ended in Openllet's own time-out and 11 were
stopped at 80 s without output (`tools/recount_evaluation.py`, line "Reasoners on the Quick Core (time-outs and errors): Openllet minimal time-outs").
These 218 lie on 21 ontologies.

## Repeats of the Java systems

Over five runs (the row and four repeats, `<system>/repeats/`):
- JFact's 29 changed tests lie on 19 ontologies, and its coverage differ count was 55 in every run.
- Openllet's five changed tests lie on two ontologies, and its differ counts were 10,724 (minimal) and 180 (coverage)
  in every run.

The earlier variation that chose ontologies for the repeats ([RUNS.md](RUNS.md), `listed`) is variation between runs of the runner's Java mode, where one reasoner instance
answers many ontologies in turn: Openllet's five runs in `openllet/earlier/` differ on 481 tests of 45 ontologies, 217
of them between match and differ; JFact's three (`jfact/per-ontology-run`, `jfact/earlier/`) on 30 tests of 18
ontologies, all between match and differ. All 45 and all 18 are among the repeated ontologies
(`<system>/repeats/selection.tsv`). `tools/recount_evaluation.py` recounts these figures.

## JFact at 120 s and 4 GiB

The rerun covered 2,687 tests of 717 ontologies: every ontology with a difference or an error under 20 s per
ontology, and 100 of the 575 with only time-outs (`jfact/relaxed-120s-4gib/selection.tsv`). The 100 were drawn with a
fixed seed by a selection script that is not in this release, so the draw itself cannot be repeated from here; the
drawn set is the file. At 120 s, 1,137 tests stayed unanswered (time-out or error), the same tests as with 20 s per
ontology (`tools/recount_evaluation.py`, line "Reasoners on the Quick Core (time-outs and errors): unanswered"). No run with a limit beyond 120 s was made.

## Errors of the Java systems

The logs name an exception for every error of HermiT and JFact and for 178 of Openllet's 193; Openllet's other 15
errors are exits after warnings (`<system>/results.tsv.gz`, column `detail`):
- HermiT: 5 errors on 5 ontologies, all inconsistency tests, each `java.lang.NullPointerException: operands cannot be
  null or empty`.
- JFact: 45 errors on 10 ontologies, each a `java.util.ConcurrentModificationException`.
- Openllet: 193 errors on 46 ontologies. 115 are `InternalReasonerException` "Nominal … is not found in the KB", and 2
  more name a nominal with another message; 55 are a `ConcurrentModificationException`; 6 "Adding edge to a pruned
  node"; and in 15 Openllet printed warnings and exited without an answer.

## rustdl

rustdl's adapter keeps as matches the 861 consistency answers whose output says that consistency was decided by
rustdl's default procedure, which rustdl calls its "consistency wedge", alone (`rustdl/results.tsv.gz`, column
`detail`). rustdl does not claim the wedge complete; the matches are kept because it is rustdl's default method: its
note names `RUSTDL_WEDGE_CONSISTENCY=0` as the switch to its main tableau. Counted strictly, rustdl's unsupported
tests rise to 26,468 (20,797 + 4,810 + 861).

## Warnings

Warnings count differently for Openllet and rustdl. Openllet's warnings stay answers and are counted in *Warned*:
1,401 answers, 1,326 in the coverage tier (1,324 matches, 2 differences) and 75 in the minimal examples (1 match, 74
differences), so 1,325 matches and 76 differences in all. Openllet logs them on standard error. The first warning of
1,023 of these answers is `RBox ignoreTransitivity Unsupported axiom: Ignoring transitivity and/or complex
subproperty axioms …`; of 247 an `Unexpected asserted clash type` on a bottom property; of 130 `Cycle detected in the
complex subproperty chain`; of one a clash of a number restriction. So 248 of them carry a warning about an
unexpected asserted clash, and 1,153 one about ignored transitivity or a complex subproperty chain (the paragraph
on protocol and scoring in the paper's results on the quick core; `detail` holds the log cut at 400 characters, PROTOCOL-first-run.md). rustdl's warnings of a dropped axiom, of what it
calls the universal role or of a case split make the test unsupported; its *Warned* cell (390 coverage, 471 minimal)
is exactly the 861 matches decided on the consistency wedge (above). The KM and Konclude adapters apply
rustdl's rule (PROTOCOL-first-run.md, the paragraph below the systems table). Both Warned cells are recounted by
`tools/recount_outcomes.py --first-run`; PROTOCOL-first-run.md, "Warned", gives the rule.

## The runner's output

The runner's `results/results.tsv` lists every test's outcome and `results/failures.tsv` the differences, each with
its evidence (the repository's README, "Reading and Re-Checking the Evidence").
