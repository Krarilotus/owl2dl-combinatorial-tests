# The second run's per-test results

The second run's rows, one folder per system; its protocol is [`../PROTOCOL.md`](../PROTOCOL.md). Cells are coverage
tier/minimal examples.

| Folder | Form | Row | Recount |
|---|---|---|---|
| `hermit/` | 300 s, alone | complete | `python3 -I tools/recount_second_run.py hermit` |
| `jfact/` | 300 s, alone | its 3,080 first-run time-outs ran in its time-out population and the watch (below); 463/2,579 are *Not settled* | `… recount_second_run.py jfact`, `… recount_timeout_populations.py jfact` |
| `km/` | 300 s, alone | its 1,047 first-run time-outs ran in its time-out population and the watch (below); 726/60 are *Not settled* | `… recount_second_run.py km`, `… recount_timeout_populations.py km` |
| `rustdl/` | ten minutes, 15 side by side | complete | `… recount_second_run.py rustdl` |
| `openllet/` | ten minutes, 15 side by side | its 552 first-run time-outs ran in its time-out population and the watch (below); 286/262 are *Not settled* | `… recount_second_run.py openllet`, `… recount_timeout_populations.py openllet` |
| `nrese/` | did not run again | complete: every test matched in the first run | `… recount_second_run.py nrese` |
| `konclude-8d2f7874/` | 300 s; passes side by side, repeats alone | complete, through the command line and through OWLlink; made in its own form (its README) | `python3 -I tools/recount_second_run_konclude.py` |
| `konclude-0.7.0/` | phases side by side and alone, 300 s then 600 s (its README) | complete, through the command line, in two readings of its failed processing steps; made in its own form (its README) | `python3 -I tools/recount_second_run_konclude_070.py` |

`python3 -I tools/recount_second_run.py` without a system recounts every row above but Konclude's.
`python3 -I tools/recount_shared_answers.py` recounts, from the attempts of HermiT, Openllet and JFact, that the three
gave the same answers on the 218 tests of `docs/derivations-218.tsv` and the ten of `docs/derivations-10.tsv` in
each attempt of this run (1,962 and 90 attempts), the answers they shared in the first run.


**How a row is made** (every system but Konclude): a test the system matched in the first run keeps that outcome;
every other test that did not time out in the first run ran again three times, and takes the outcome of its three
attempts where they agree, *Varies* where they do not. A first-run time-out runs again in its system's time-out
population and the watch (below); `tests.tsv.gz` keeps it as *Incomplete*, and `timeout-population/cells.tsv.gz` gives its cell. The rule is stated in full in `tools/recount_second_run.py`,
which rebuilds every cell from the first run's rows (`../<system>/results.tsv.gz`) and the attempts.

**Files of each system folder.**

- `tests.tsv.gz`: one row per scored test, sorted by test id: `test_id, tier, question, expected,
  first_run_verdict, first_run_answer, attempt_1, attempt_2, attempt_3, class, cell`. An attempt's outcome is
  `answer:<answer>`, `crash:<exception or exit code>`, `refusal:<the adapter's line>`, `no-answer` or
  `memory:<which limit of ours>`; the attempt columns are empty for a test that keeps its first-run outcome.
- `calls.jsonl.gz` (where the system ran again): one JSON object per call as the driver recorded it: the test, the
  attempt, `mode` (`alone`, or `par` for side by side), wall and processor time (s), peak resident memory of the
  process tree (MiB), exit code, whether the call reached the time limit, whether it was void, the system's standard
  output and error, and `row`, the released runner's row for the call (`src/runsuite/run_suite.py`, v1.0.0).
- `setup/` (`setup/a/`, `setup/b/` where two jobs made the row): for the Java systems the Java version and the
  container image; the machine's `lscpu` and memory; the SHA-256 of what ran (the runner jar, the released runner,
  the adapter, the reasoner's binary for KM and rustdl, and the driver), with paths inside the job's container
  (HermiT, JFact) or cut to file names (KM, rustdl, Openllet).

**The time-out populations and the watch (Openllet, JFact, KM).** Each first-run time-out ran again in its system's
time-out population: 600 s per call, calls side by side, the consistency question of each ontology first
([`../PROTOCOL.md`](../PROTOCOL.md)). A test the population answered in three attempts takes their class. The
questions that gave no answer within 600 s, or passed their memory share, were then watched: one question per ontology
at a time, with no deadline, side by side under a memory share of 0.18 to 6 GiB per call, or alone under a grant of
10 or 20 GiB; when that question answered, its ontology's other questions followed. A watched call that had used one
hour of processor time without an answer was recorded and gave up its place (a JFact call already after 300 s of
processor time when three thread dumps, 10 s apart, all showed its main thread in `DlSatTester.resize`). The calls
still running were stopped at 06:50 on 17 December. Each watched question ran once. In the paper's table:

- **Time-out:** only a call that ran without a deadline until our stop ended it (Openllet 4/0, JFact 0/4, KM 4/0);
- **Memory:** a call that passed its grant while running alone (JFact 29/5);
- **Not settled:** every other question without an answer, including the calls our own rules ended earlier: no
  answer within 600 s in the population and not watched afterwards, a watched call given up with no answer at one
  hour of processor time or by JFact's rule above; also the ontology's consistency question did not finish, the
  question was held while another question of its ontology was watched, it passed a share side by side and never
  ran alone, or it had fewer valid attempts than the rule asks;
- **Match:** KM's includes 78 coverage tests answered in the watch, one attempt each and without a deadline (43 within
  ten minutes of processor time, 27 within an hour, 8 after more, the longest after 29,292 s); each of them matched.

`python3 -I tools/recount_timeout_populations.py [<system>]` rebuilds every cell from the files below, prints each
part of Not settled, and prints `ALL MATCH`. In `<system>/timeout-population/`:

- `classes.tsv.gz`: the population's class of each test;
- `watch/jobs.tsv.gz`: each watch job's label, memory share in GiB, number of calls, and whether its calls ran until
  the stop;
- `watch/<label>.calls.jsonl.gz`: each watched call as the driver recorded it (as `calls.jsonl.gz` above, with the
  processor time at which it was given up and the names of its thread dumps);
- `watch/<label>.night-stop.tsv.gz`: the per-minute records of the job whose calls ran until the stop (time, test,
  attempt, elapsed s, processor s, resident MiB);
- `cells.tsv.gz`: each first-run time-out's cell and its source.
