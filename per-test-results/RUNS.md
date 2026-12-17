# The runs behind the paper's results on the quick core

Every table here has the released runner's columns ([PROTOCOL-first-run.md](PROTOCOL-first-run.md)), one row per test, sorted by test
id. `<system>/results.tsv.gz` is the system's first-run row. The folders below hold the further
runs that the section refers to, on time-outs, errors and repeats, and that it leaves to
this release. `python3 -I tools/recount_evaluation.py`, run from the repository root, recounts each of their numbers
from these files and prints `ALL MATCH`.

## Repeats under the protocol of the outcomes table

Same protocol, adapter and binary as the row: `--cmd`, 20 s per question, start included, no address-space limit,
each run alone on its machine. A repeat asks a chosen set of ontologies again. `selection.tsv` lists the set:
tier, ontology id, and why it was chosen:
- `differ`, `error`: a difference or error in the row;
- `listed`: it varied in earlier runs of the system (the earlier runs below: for Openllet the five in
  `openllet/earlier/`, for JFact `jfact/per-ontology-run` and the two in `jfact/earlier/`);
- `moved A>B`: its outcome moved between the earlier run and the row;
- `control`: one of 200 ontologies drawn at random from the system's other ontologies.

| Folder | Runs | Tests (ontologies) | What changed |
|---|---|---|---|
| `hermit/repeats/r1`…`r4` | 4 repeats, eight questions at a time | 2,183 (492, 200 of them controls) | no test |
| `jfact/repeats/r1`…`r4` | 4 repeats, eight at a time | 3,323 (832, 200 controls) | 29 tests, each between match and differ; JFact's minimal differ count is 741 in the row and 745, 739, 740 and 735 in `r1` to `r4`; 725 minimal tests differ in all five runs and 754 in at least one |
| `openllet/repeats/r1`…`r4` | 4 repeats, eight at a time | 2,815 (324, 200 controls) | 5 tests, each between match and error |
| `km/repeats/r1`…`r4` | 4 repeats, two at a time | 1,621 (237, among them every ontology with a difference, and 200 controls) | no test |
| `nrese/repeats/r1` | a repeat whole run (a fresh build, the same binary hash) | 44,669 | no test |
| `rustdl/repeats/r1`, `r2` | two more whole runs: `r1` before the row on a machine not reserved for it, `r2` after | 44,669 each | no test |
| `konclude-*/repeat/` | a repeat whole run of each Konclude state ([PROTOCOL-first-run.md](PROTOCOL-first-run.md), "Konclude") | 44,669 each | 46 tests at 0.7.0 (one between match and differ), 52 at `189a00b1` ([DETAILS.md](DETAILS.md), "Repeat runs") |

[changed-tests.tsv](changed-tests.tsv) lists every test whose outcome changed: system, test, tier, ontology, and its
outcome in the row and in each repeat. "Five runs" are the row and the four repeats. No control changed in any
system. The 95 % bound on the repeat runs follows from the 200 controls: if none of them changes, then
with 95 % confidence fewer than 1.5 % of the ontologies not repeated would change ((1 − 0.015)^200 < 0.05).

## KM with and without an address-space limit (`km/limits/`)

The four minimal ontologies on which KM's row has time-outs that it does not have under a limit (`selection.tsv`,
44 tests). One KM process at a time, on one machine reserved for the job, through the runner's `--cmd` mode with
20 s per question: `none-run1` and `none-run2` with `--mem-mb 0` (no limit), `8gib` with `--mem-mb 8192`, `2gib` with
`--mem-mb 2048`. Without a limit KM timed out on the same 28 of the 44 tests in both runs, and they are time-outs in
its row too; at 2 and 8 GiB it answered all 44 correctly, each within 11 s. The 17.6 GiB of KM's run without a limit is the job scheduler's reading of the no-limit job, not a file the job wrote, so it is not here: the
highest of its once-a-second readings of the job's memory group (memory in use less page cache and reclaimable
kernel memory), 17.61 GiB, over both runs, with one KM process at a time beside the runner.

## Earlier protocols, for the paper's comparisons

| Folder | Run | Shows |
|---|---|---|
| `jfact/per-ontology-run` | JFact on all 44,669 tests with 20 s per ontology, all questions of an ontology on one reasoner instance, 1,536 MiB heap, six JVMs (the run of the paper's earlier versions; its driver is not in this release) | the earlier JFact run with 20 s per ontology: 575 ontologies with only time-outs; eight of JFact's differences in its row were time-outs there |
| `jfact/relaxed-120s-4gib` | JFact through the runner's Java mode (`--reasoner jfact --heap 4g --jobs 4 --timeout 120`): 120 s and a 4 GiB heap per ontology, on 2,687 tests of 717 ontologies (`selection.tsv`: every ontology with a difference or error in the per-ontology run, and a sample of 100 of the 575 with only time-outs) | the rerun at 120 s: the same 1,137 tests stayed unanswered (time-out or error) as with 20 s per ontology |
| `openllet/earlier/java-mode-20s-r0`, `-r1`, `-r2` | Openllet through the runner's Java mode with its defaults (20 s and a 1,536 MiB heap per ontology, one reasoner instance for many ontologies in turn): `r0` the run of the paper's earlier versions, four at a time; `r1` and `r2` two later runs of v1.0.0's runner, four at a time | with the two below, the earlier variation that chose ontologies for the repeats (`listed`): 481 tests on 45 ontologies differ between the five runs, 217 of them between match and differ; every one of the 45 is in `openllet/repeats/selection.tsv` |
| `openllet/earlier/java-mode-120s-6gib-2w`, `-120s-4gib-4w` | the same with `--heap 6g --jobs 2 --timeout 120` and with `--heap 4g --jobs 4 --timeout 120` | as above |
| `jfact/earlier/java-mode-20s-r1`, `-r2` | JFact through the runner's Java mode with its defaults, eight at a time | with `jfact/per-ontology-run`, the earlier variation: 30 tests on 18 ontologies differ between the three runs, all between match and differ; every one of the 18 is in `jfact/repeats/selection.tsv` |
| `openllet/fresh-jvm-60s` | Openllet in a fresh JVM per question (`smallscope.CheckEntailment` with Openllet's own limit at 60 s, the JVM stopped at 80 s, the runner's at 90 s), on the 11,751 tests an earlier run had counted against Openllet | of Openllet's 262 minimal time-outs, 218 stayed unanswered: 207 ended in Openllet's `TimeOutException`, 11 (all of `w2189`) gave no answer before the JVM was stopped |

`openllet/earlier/java-mode-20s-r0` was changed in one column: its `evidence_path` held the absolute path of the
machine's copy of the evidence, and was replaced, test by test, by the released relative path (`evidence/...`, as
in every other table here). The other twelve columns are byte for byte as the run wrote them; the table as run had
SHA-256 `4afde410a9d750fed4a587903e046e664b3f332a7b89d59cc874e4facfffc3bf` (44,669 rows, every `evidence_path`
replaced, no other column changed, no test missing).

## NRESE 1.5.0 on the whole complete tier (`nrese/survey-1.5.0/`)

The paper's results on the quick core state that NRESE 1.5.0 gives the same answers as 0.1.0 on every ontology of the complete tier. NRESE at
release v1.5.0 (commit `1f323e0e`) answered every ontology of the complete tier with its example program
`scope_check`, in three slices (`commands.txt`); `answers.tsv.gz` is the three slices joined (their SHA-256 in
`slices.sha256`, as the run wrote them), `manifest.tsv` and `build.sha256` the build. One line per ontology:
index, answer code (consistency and the ten other questions), certificate kinds, milliseconds, the format of the
dataset record's `answers-nrese-0.1.0.tsv.gz`. `python3 -I tools/recount_survey.py <record>/answers-nrese-0.1.0.tsv.gz`
compares the two: the same 2,761,335 ontologies, no answer code differs. The certificate kinds differ on
1,381,752 ontologies, all one way: where 0.1.0 recorded no certificate for a question (`-`), 1.5.0 records a
model (`m`).

## The unscored observations (`nrese/observations/`, `hermit/observations/`)

The paper's description of the quick core's format and contents reports NRESE 1.5.0's and HermiT's answers
on `c2413` and the time of NRESE's calls. NRESE 1.5.0 and HermiT ran the 286 questions of
`manifests/observations.ofn` under the protocol of the outcomes table (`--manifest manifests/observations.ofn --timeout 20
--mem-mb 0 --jobs 8`), each with its machine reserved, on 13 Dec 2026. The builds and adapters are the rows':
`dl_classify` SHA-256 `18cb8552b87c959a3ac982b37ed4e61247b049b143a7e95534ae054186cdc22b` (the same binary as
`nrese/`), `adapters/as-run/nrese_check.py` `c93b91fe…926b3f`, `adapters/as-run/check.sh` `e8b12470…eb765`,
`src/runsuite/run_suite.py` of v1.0.0 `c19af05c…96b531`; the Java runner was built again from `src/runner` (`mvn package`, a
jar's hash differs between builds, as between `hermit/`'s two parts). Every test's verdict is `observation`: the
runner scores none of them. `python3 -I tools/recount_scored_set.py` recounts the breakdown of the 286 from
`manifests/` and `evidence/` and, from these two runs, `c2413`'s answers (inconsistent in all eleven calls of each)
and NRESE's 14.7 to 15.5 s per call against 166 ms for its slowest scored test.

## Machines

`machines/runs.tsv` gives each folder's machine model (`machines/*.txt`: `lscpu` and `MemTotal`), whether the machine
was reserved for the run, and the run's memory ask with the job scheduler. The eight rows ran on reserved machines.
`rustdl/repeats/r1`, `openllet/fresh-jvm-60s`, `jfact/relaxed-120s-4gib`, the earlier runs and the complete-tier rerun had
machines not reserved for them, so other work could run beside them; for `jfact/per-ontology-run`,
`openllet/earlier/java-mode-20s-r0` and `nrese/survey-1.5.0` the machine's model was not recorded.

## Konclude's two interfaces on seven tests (`konclude-8d2f7874/seven/`)

Nine tests (seven on which Konclude's command line answers *not entailed* and two controls), each called through
the command line and through the OWLlink interface of Konclude at commit `8d2f7874` and of the 0.7.0 release, one
call at a time, with every command, exit status and output kept. Its [README](konclude-8d2f7874/seven/README.md)
gives the tests, the calls and what each interface answered. This run is not part of any row.
