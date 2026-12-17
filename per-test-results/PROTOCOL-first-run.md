# The first run: per-test results under one protocol (20 s per question)

This page documents the first run of the seven systems on the quick core: 20 s per question and, for the Java
systems, a heap of 1,536 MiB, through the v1.0.0 runner and the adapters in `adapters/as-run/`. The rows below and
their recounts are that run's. The second run, under a revised protocol, has its own page: [PROTOCOL.md](PROTOCOL.md).

`<system>/results.tsv.gz` holds the released runner's rows (`src/runsuite/run_suite.py`, v1.0.0) for all 44,669
scored tests, one row per test, sorted by test id: `test_id, tier, ontology_id, class_label, question, test_type,
expected, reasoner_answer, verdict, evidence_status, evidence_path, ms, detail`. `verdict` is `pass` (match),
`fail` (differ), `unsupported`, `timeout` or `error`; `detail` is the first line the system wrote to standard
error beyond fixed start-up output (empty if none). Where a system ran in several shards, their rows are joined
unchanged. Konclude's two folders hold more; see [Konclude](#konclude) below.

Recount: `python3 -I tools/recount_outcomes.py --first-run` from the repository root prints every cell of the first run's eight rows
(coverage tier/minimal examples, the order of the paper's columns) beside the stated value and `ALL MATCH`. `python3 -I tools/recount_details.py`
recounts the measured details the paper leaves to the release ([DETAILS.md](DETAILS.md)).

## Protocol

Every system ran on the command line, through the runner's `--cmd` mode:

    python3 src/runsuite/run_suite.py --manifest <tier manifest> --cmd "<adapter command>" --timeout 20 --mem-mb 0 --jobs <N> --out <dir>

- one new process per question, 20 s per test including the start, no address-space limit (`--mem-mb 0`);
- memory: 18 GiB (19,327,352,832 bytes, the container's `memory.max`) per container for the Java systems and for
  Konclude, 12 GiB (12,884,901,888 bytes) for NRESE's container, shared by the run's eight questions; rustdl and KM
  ran outside a container, bounded by their job's memory line, above which the job scheduler stops the job: 22 GiB
  for KM (its ask of 20 GiB and a tenth) and 11 GiB for rustdl (10 GiB and a tenth);
- each run of the eight rows alone on an AMD Ryzen 7 7800X3D (8 cores, 16 threads) or Ryzen 9 5950X (16 cores,
  32 threads), each with 32 GB installed; eight questions at a time (rustdl four, KM two). The Java systems ran in
  `maven:3.9.9-eclipse-temurin-21` containers and NRESE in a `rust:1.98.1-bookworm` container, each with a CPU quota
  of 8; Konclude's runs had the 5950X, in a fresh `ubuntu:24.04` container with a CPU quota of 8.

The setup records are beside the rows. `<system>/setup.txt` (HermiT, Openllet, JFact, NRESE) holds, as each run
wrote them and under a line `### <part>/<file>`, the runner's calls, the Java or Rust version, the container image,
its `memory.max`, `nproc`, the SHA-256 of the runner and the adapter as run, the tests each part kept, and its
steps' times. For rustdl and KM, `setup.txt` holds the setting lines of each run log (the line naming the machine
is left out and a binary's path is cut to its file name) and the runner's call from the job script, whose other
lines name internal folders. `machines/ryzen-7-7800x3d.txt` and `machines/ryzen-9-5950x.txt` are the two machines'
`lscpu` output and `MemTotal`; `machines/runs.tsv` gives, for every staged run, its machine, whether the machine was
reserved for it, and its memory ask with the scheduler (GiB). `tools/recount_evaluation.py` checks these settings
(its lines marked `PROTOCOL`).

| System | Folder | Adapter command (`{task}`, `{premise}`, `{conclusion}` filled by the runner) | Program |
|---|---|---|---|
| HermiT 1.4.5.519 | `hermit` | `sh adapters/java/check.sh <dl-runner.jar> hermit {premise} {conclusion}` | the suite's `smallscope.CheckEntailment` (`src/runner`, OWL API 5.1.20), OpenJDK 21.0.7 (Temurin), `-Xmx1536m`; the jar was built from `src/runner` (v1.0.0) with `mvn package` in each run (image `maven:3.9.9-eclipse-temurin-21`), so its hash differs between runs by its build time stamps |
| Openllet 2.6.5 | `openllet` | `sh adapters/java/check.sh <dl-runner.jar> openllet {premise} {conclusion}` | as HermiT |
| JFact 5.0.3 | `jfact` | `sh adapters/java/check.sh <dl-runner.jar> jfact {premise} {conclusion}` | as HermiT |
| NRESE 1.5.0 | `nrese` | `python3 adapters/nrese/nrese_check.py <dl_classify> {task} {premise} {conclusion}` | example program `dl_classify` of the public release v1.5.0 (commit `1f323e0e3ee6e61e464da6d53ce45fe162de5526`), built with `cargo build --locked --release -p nrese-dl --example dl_classify` (Rust 1.98.1); SHA-256 `18cb8552b87c959a3ac982b37ed4e61247b049b143a7e95534ae054186cdc22b` |
| rustdl at `6e576f59` | `rustdl` | `<rustdl_adapter> <rustdl> <stderr.tsv> {task} {premise} {conclusion}`, `RAYON_NUM_THREADS=1` | https://github.com/MaastrichtU-IDS/rustdl at commit `6e576f59` (reports 0.5.0); binary SHA-256 `9eb07f5bfe1797ebb9dac29a9a7010d199e2cf05947ec9322b6100ae83bc6e93`; adapter built with `rustc -O --edition 2024 adapters/rustdl/rustdl_adapter.rs` |
| KM 2.0.2 | `km` | `<km_adapter> <km> <stderr.tsv> {task} {premise} {conclusion}`, `RAYON_NUM_THREADS=1` | https://github.com/bio-ontology-research-group/kobayashi-marust, release v2.0.2 (commit `4810fe79`); binary SHA-256 `31c80bdbe6e6cfbcdfa4aac8f976eb2a5a02a6dacb84ee7dfe3348a65186eb52`; adapter built with `rustc -O --edition 2024 adapters/km/km_adapter.rs` |
| Konclude 0.7.0 | `konclude-0.7.0` | `python3 -I adapters/as-run/konclude_adapter.py <Konclude> <adapter-log.tsv> {task} {premise} {conclusion}` (Python 3.12) | the developers' release `Konclude-v0.7.0-1138-Linux-x64-GCC-Static-Qt5.12.10.zip` from https://github.com/konclude/Konclude/releases (SHA-256 `37216c18f45a80165aec1e76aeefd62d933d6a3f8f134c5aca0707c676fda76e`, checked in each run), binary SHA-256 `5484f16dcff71486a5deed9cf9cea8a0f7febf115aaa6915ad2e8c1cf16965e3` in all three runs, banner "v0.7.0-1138 - 500e11d9 (Jun 19 2021)"; `libpcre3` 8.39 from Ubuntu 22.04 (`libpcre3_8.39-13ubuntu0.22.04.1_amd64.deb`, SHA-256 `0d1eb051047eb0c637c893f618f45e1d419863bfa3bc821897ee05ad418ba22e`) |
| Konclude at `189a00b1` | `konclude-189a00b1` | as for 0.7.0 | https://github.com/konclude/Konclude at commit `189a00b14350fe3b07bdb5f33287f5966b5cf37e` (8 December 2026), built in the run with `qmake KoncludeWithoutRedland.pro` and `make -j4` (g++ 13.3.0, Qt 5.15.13 from Ubuntu 24.04's packages); binary SHA-256 `78acbb97d9ad507fbfba0c8cb4767852d227f2697d50a24dd9c15b2edaa3826c`, the same in all three runs; banner "v0.7.0-1139 - 867b65da (Dec 15 2026)", the repository's fixed revision string and the build date |

`<dl-runner.jar>` is built from `src/runner` (`mvn package`). The rustdl, KM and Konclude adapters report as
`unsupported` every refusal, parse error and answer that the reasoner marks as affected by a construct it dropped,
skipped or handles incompletely. The NRESE adapter reports `unsupported` for any `incomplete:` line or an `unknown`
verdict; its header documents the mapping. The Java wrapper kills the JVM at 21 s, so that no process outlives the
runner's 20 s by more than about a second.

The Java, NRESE and Konclude adapters ran as they are in `adapters/as-run/`. Since these runs, the copies in
`adapters/java/` and `adapters/nrese/` take the time limit (and the Java heap) as optional parameters that default
to the values above, so the runner's `--timeout` reaches them (README, "New in v1.1.0"); `adapters/konclude/` holds
the Konclude adapters of the second run ([PROTOCOL.md](PROTOCOL.md)). To repeat a row exactly, use the files in
`adapters/as-run/` in place of the paths in the table.

**How each adapter scores a flagged answer** (the paper's results on the quick core, paragraph on protocol and scoring). The Java adapter
(`adapters/java/check.sh`) starts the runner's `smallscope.CheckEntailment` for each question and passes its answer on
as given: a warning the reasoner logs does not change the answer. It joins the log lines other than SLF4J's start-up
notice into one standard-error line, cut at 400 characters, which the runner keeps in `detail`. The rustdl, KM and
Konclude adapters instead report as `unsupported` every refusal, parse error and answer that the reasoner marks as
affected by a construct it dropped, skipped or handles incompletely (above); rustdl's answers decided by its
consistency wedge alone are kept as matches ([DETAILS.md](DETAILS.md), "rustdl").

**Warned** (the last column of the tables of outcomes per test). A scored answer, a match or a difference, is *warned* when its process wrote to
standard error beyond fixed start-up output, i.e. when its `detail` column is not empty; for Konclude, which writes
its whole log to standard output, when its `adapter-log.tsv.gz` line counts a `{warning}` line (`warning_lines` > 0).
Time-outs, errors and unsupported tests are not counted. `tools/recount_outcomes.py` applies this rule;
[DETAILS.md](DETAILS.md), "Warnings", says what Openllet's warnings say.

SHA-256 of the adapters as run: `adapters/as-run/check.sh` `e8b124707d8d53d9ef55cd22781dabfb9c85b462cb492e015d359f1fdb2eb765`,
`adapters/as-run/nrese_check.py` `c93b91fecb88cb0f32f038d2c81e05d505e8cc663f0e8325883e812768926b3f`,
`adapters/rustdl/rustdl_adapter.rs` `a2904d3366d2fdc39bb0320a2de813a5d5dbc2751ac54aa3d7ad58ea0fef254d`,
`adapters/km/km_adapter.rs` `76988808987efcf1eafaa08b5bd61f18df592e6079138f57bbb34df915a8857d`,
`konclude_adapter.py` `5a4cb580531a59da0ee3fd079141ea53276cbe45563fa5836d7c0c9661f5b477` (published
in `adapters/as-run/` as `d453b106fde8c11e01136d358b987f233f7031baece4c08332b98186f75d76ea`) and
`konclude_adapter_raw.py` `12418f777d29e659bf8971839c414c5c39bdb6e086de75a9b632448b1de6b4ed`
(published in `adapters/as-run/` as `0cdd7964732df74348595a06bd028c8f1947dbc02a1211a07ebd0ed86786c30a`). The two Konclude files differ from
the files as run in one comment only (line 282, line 299 in the raw variant), where an internal run name was replaced
by "found by a probe on w0007".

The repeat runs the paper reports (of the Java systems on selected ontologies, the further whole runs of rustdl and
NRESE, the repeats of KM on 237 ontologies), KM's runs with and without a limit, and the runs under earlier
protocols that the paper's results on the quick core compare with are in the systems' folders; [RUNS.md](RUNS.md) lists them, and
`python3 -I tools/recount_evaluation.py` recounts the section's numbers from them. Konclude's repeat runs are
in `konclude-*/repeat/`.

## Konclude

Each Konclude folder holds three runs of the whole suite under the protocol above, with the same binary:

| Path | Run |
|---|---|
| `results.tsv.gz`, `adapter-log.tsv.gz` | the run of the system's first-run row |
| `repeat/` | the repeat run, a whole run again (the repeat runs of the paper's results on the quick core) |
| `raw-run/` | the raw run, a whole run with the raw-output variant of the adapter, which keeps Konclude's output for every test that did not end in a match |
| `konclude-0.7.0/results-rescored.tsv.gz`, `repeat/…`, `raw-run/…` | the three 0.7.0 runs scored by the general rule below (the first run's 0.7.0 row is the first); `affected-0.7.0.tsv` lists the table run's 2,929 calls it changes |
The `results.tsv.gz` files stay as the runs wrote them.

`adapter-log.tsv.gz` has one line per call that ended inside the runner's 20 s (a time-out leaves none), sorted by
test id: `test_id, rc, outcome, warning_lines, error_lines, reason, non_info_lines` (Konclude's exit code, negative
for a signal; the adapter's answer; the number of `{warning}` and `{error}` lines; the line that decided an
unsupported or error outcome; the first lines other than `{info}`, cut). Konclude writes its whole log to standard
output and nothing to standard error, so its *Warned* counts answers whose log line counts a `{warning}`.

How the adapter puts a question to Konclude, one process each, always with one worker thread (`-w 1`): a consistency
question as `Konclude consistency -w 1 -i P`; `SubClassOf(X Y)` as `Konclude classification -w 1 -i P -o H.xml`,
entailed if Konclude reports the premise inconsistent or Y is reachable from X in the written hierarchy;
`ClassAssertion(C i)` as `Konclude realisation -w 1 -i P -o T.xml`, entailed if Konclude reports the premise
inconsistent, C is owl:Thing or the written types hold the assertion. The file's header gives every rule.

**Scoring: the general rule.** A Konclude call that prints an `{error}` line is an Error, also when its output reports
the premise inconsistent. The adapter as run made one exception: where Konclude's classification or realisation
printed "'<step>' processing step failed." `{error}` lines beside "… is inconsistent.", it took the report of
inconsistency as the answer and scored the queried conclusion as entailed (`konclude_adapter.py`, lines 281–297).
The first run's outcomes table scores 0.7.0 by the general rule instead: those calls are Errors. They are 2,929 calls of the table's run
(2,879 minimal, 50 coverage; 1,757 classification and 1,172 realisation calls on 293 ontologies), each with only
step-failed lines logged, each on a premise the expected answers make consistent. Read as answers, as the files as
run show them, 2,925 would differ and four would match, and the row would read (coverage/minimal) Match 27,215/11,830,
Differ 127/3,905, Error 419/803. At `189a00b1` no call falls under the rule. `tools/rescore_konclude.py` finds the calls from the
adapter's log alone (outcome an answer and `error_lines` > 0: the adapter checks signal, unsupported, other error
lines and exit code before the answer, so only exempted lines remain) and writes the rescored files; the repeat
run has 2,929 such calls and the raw run 2,930. `python3 -I tools/recount_outcomes.py --first-run --as-run` prints both rows.
`tools/rescore_konclude.py` is the measuring script (SHA-256 `459c3d2aea378dd58f410b8efb8f7b9d179e7aadedbb8dd02d1f950409c47122`)
with this repository's paths and run names in place of the machine's, one check of section 4 dropped (it read a
list not in the release) and wording of its comments; its rescoring code is unchanged and gives the same rows
(SHA-256 of the published script `45ee69d1921d137ffe35d37d927231f0b6468fe60148c3d173df87facf08f47c`).

**Errors.** At 0.7.0, of 4,151 errors (469 coverage, 3,682 minimal), 2,929 are the calls under the rule, 1,218 processes ended by a
segmentation fault (`rc` −11) and 4 killed (`rc` −9). At `189a00b1` every error is a process ended by a signal: 122
segmentation faults and 13 kills. The adapter's header says a kill may come from "the job's memory bound"; that is
not a finding. The sender of the kills was not determined, and the files cannot show it.

**The raw run.** `raw-run/raw-nonmatch.tar.gz` holds `raw/<test>.txt` (the command line, Konclude's output as it was
written, and `rc=…` if the call finished; a time-out leaves partial output and no `rc=` line) and `raw/<test>.xml`
(the written hierarchy or types) for every test of that run that did not end in a match: 5,622 at 0.7.0, and at
`189a00b1` 19,057 plus 10 matches listed beforehand (the ten 0.7.0 differences an earlier reading could not open).
`raw-index.tsv.gz` lists them: `test_id, verdict, reasoner_answer, why_kept, has_txt, has_xml, call_finished`.
The paths in the outputs are the runner's and the adapter's temporary folders inside the container. The raw-output
variant (`konclude_adapter_raw.py`) differs from the adapter of the rows only in how it runs Konclude when
`KONCLUDE_DUMP_DIR` is set: it writes Konclude's output straight into the file, so a call stopped at 20 s keeps its
partial output; the rules that read the output are the same. The rows of the paper are the first runs; the raw run's
outcomes equal them on 44,637 tests at 0.7.0 and 44,617 at `189a00b1`.
