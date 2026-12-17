# Konclude 0.7.0, second run

Per-test results of the second run for the developers' release of Konclude 0.7.0 (build 1138, binary SHA-256
`5484f16dcff71486a5deed9cf9cea8a0f7febf115aaa6915ad2e8c1cf16965e3`, the binary of the first run,
[`../../PROTOCOL-first-run.md`](../../PROTOCOL-first-run.md)) on all 44,669 scored tests, through its command line.
The adapter is `adapters/konclude/konclude_adapter_raw.py` (SHA-256 as run
`f4269a50545f47314d3cd6401827e64366e77e2e07ad5fccc21082980823d3e5`, the same in every phase, as for
`../konclude-8d2f7874/`). The row was made in its own form, in phases, each phase one job in one container:

| Phase (folder under `passes/`) | Processor | Tests | At a time | Container | Limits |
|---|---|---|---|---|---|
| First pass (`first-pass/whole/`) | AMD Ryzen 9 5950X | 44,669 | 12 | 22 GiB, 16 processors | 300 s; a time-out needs 270 s of processor time |
| Rerun of the calls that waited (`first-pass/waited-staggered/`) | the same | 80 | staggered: one call holds the core until it waits | the same | 300 s |
| The same, alone (`first-pass/waited-alone/`) | the same | 12 | 1 | the same | 300 s |
| Void tests alone (`first-pass/void-alone/`), stopped after 43 tests | the same | 43 | 1 | the same | 300 s |
| Three attempts of the tests that did not match (`attempts/side-a1/` to `side-a3/`) | AMD Ryzen 7 7800X3D | 5,203 | 7, then 1 for each call that ended by a signal, at a limit or void (`side-a<k>-alone/`) | 22 GiB, 16 processors | 600 s; a time-out needs 540 s of processor time; a call with under 1 s of processor time is recorded as waiting at 300 s and ended |
| Void tests, attempt 1 (`void/a1/`, `void/a1-alone/`) | AMD Ryzen 9 5950X | 679 | 3, then 1 as above | 22 GiB, 4 processors | as the row above |
| Tests whose calls waited, rerun (`waited/staggered/`) | AMD Ryzen 9 5950X | 192 | staggered, as above | 4 GiB, 2 processors | as the row above |
| Void tests, attempts 2 and 3 (`void/a2/`, `void/a3/`, their `-alone/`) | AMD Ryzen 5 3600X | 679 | 5, then 1 as above | 6 GiB, 8 processors | as the row above |
| Over-share tests, alone (`../overshare/`, its README) | AMD Ryzen 9 5950X, AMD Ryzen 7 7800X3D | 103 | 1 | 22 GiB, 2 processors | as the row above |

Side by side, each call's share of memory is the container's memory divided by the number of calls at a time; alone
it is all of it. A call is void when a swap-in or a memory kill was counted during it, or when it passed its share
beside others. In the first pass a swap-in anywhere on the machine voided a call; in the later phases only a swap-in
of the container's own memory does (both counts are in `measure.tsv.gz`).

## The row (coverage tier/minimal examples)

A call of 0.7.0 that reports a failed processing step is an Error in reading A, also when the same output reports the
premise inconsistent; in reading B such a call, if it ended without a signal and its only error lines are of that
kind, takes the inconsistency report as its answer.

| Reading | Match | Differ | Unsupported | Time-out | Error | Varies | Void | Waited |
|---|---|---|---|---|---|---|---|---|
| A | 27,222/11,834 | 80/1,025 | 0/0 | 4/13 | 459/3,681 | 6/2 | 74/59 | 110/100 |
| B | 27,226/11,834 | 116/3,329 | 0/0 | 4/13 | 419/1,377 | 6/2 | 74/59 | 110/100 |

`python3 -I tools/recount_second_run_konclude_070.py` rebuilds every cell of both rows from the phases' tables and
prints `ALL MATCH`. How each test's cell is made:

- **Matched in the first pass** (38,431 tests): Match.
- **Did not match** (5,203): three attempts; an attempt's call that was asked again alone takes the alone call's
  outcome. Three agreeing attempts give the cell (5,195 tests), any other test is Varies (8).
- **Waited in the first pass** (80, 300 s with under 1 s of processor time): Waited. Their staggered rerun waited
  again on all 80; 74 of those calls were void by swap-ins on the machine, and of these 12 waited again alone and 62
  in the staggered rerun of 16 December.
- **Void in the first pass** (955):
  - 679 asked three times: as above. 623 match, 7 differ, 45 end by signal 11 in every attempt (Error), and 4 are
    time-outs (`cov-c3329-a_in_A`, `-a_in_B`, `-b_in_A`, `-b_in_B`, 598.9 to 600.1 s of processor time in every
    attempt, side by side and alone);
  - 103 over-share tests asked once alone at 22 GiB: 13 time-outs (Time-out) and 90 ended by the container's memory
    limit, *stopped by our setup*, counted in the Void column;
  - 43 asked once alone before that phase stopped: 20 waited and 23 were ended by the container's memory limit
    (stopped by our setup), counted in the Void column;
  - 130 that waited, rerun staggered on 16 December: all waited again (Waited).

The Void column is thus 74/59: the 90 over-share tests (74/16), the 23 and the 20 above. Every waiting call of the
reruns (80 and 192 staggered, 12 alone) reached 300 s with at most 300 ms of processor time.

## Files

- `tests.tsv.gz`: one row per scored test, sorted by test id: `test_id, tier, question, expected, first_pass` (the
  outcome in the first pass), `route` (the phase it went to, as listed above), `attempts_a`, `attempts_b` (the three
  attempts' outcomes in each reading, empty where none ran), `cell_a`, `cell_b`. Outcomes are the runner's words:
  `pass` (Match), `fail` (Differ), `unsupported`, `timeout`, `error`, `varies`, `void`, `idle` (Waited).
- `passes/<phase>/`: `outcomes.tsv.gz` (per call the outcome, verdict, answer, measurement status, wall and processor
  time in ms, peak resident memory in kB, exit code, swap-ins and kill counters), `measure.tsv.gz` (the same calls as
  measured), `results.tsv.gz` (the released runner's rows, `src/runsuite/run_suite.py`, v1.0.0),
  `adapter-log.tsv.gz` (the adapter's line per call), `raw-nonmatch.tar.gz` (Konclude's output for every call that
  did not match; reading B reads it) and `waits.tsv.gz` (for calls that waited: the state of every thread at the
  deadline). In `first-pass/void-alone/` and `first-pass/waited-alone/` the job stopped before writing its tables;
  their `measure.tsv.gz`, `adapter-log.tsv.gz` and `waits.tsv.gz` are the container's own logs.
- `overshare/`: the 103 over-share tests (its README), also recounted by
  `python3 -I tools/recount_konclude_070_overshare.py`.
- `setup/`: the binary's SHA-256 (the same in every phase) and, for each job, `machine-<job>.txt` (its processor,
  the cores the calls were pinned to with each core's two logical CPUs, the container's memory in bytes, its CPU
  quota, `MemTotal` and `SwapTotal`).
