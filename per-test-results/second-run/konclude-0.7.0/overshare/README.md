# Konclude 0.7.0: the 103 over-share tests of the second run

Part of Konclude 0.7.0's second-run row ([`../README.md`](../README.md)).

In the second run's shared pass, the calls of 103 tests of Konclude 0.7.0 (74 coverage tests on seven ontologies,
29 minimal-example tests on three) used more than their share of the container's memory. Under the second run's
protocol (`../../../PROTOCOL.md`) each of them was asked once more, alone:

- one call at a time, in a container of 22 GiB with 2 processors;
- 600 s per call; a call that reaches it counts as a time-out only with at least 540 s of processor time;
- a call with under 1 s of processor time is ended at 300 s (none was);
- memory kills and swapping are counted for the container and for each call.

The binary is the developers' release that the first run used (binary SHA-256
`5484f16dcff71486a5deed9cf9cea8a0f7febf115aaa6915ad2e8c1cf16965e3`, `../../../PROTOCOL-first-run.md`). The adapter is
`adapters/konclude/konclude_adapter_raw.py`, with its guard set above the deadline (`KONCLUDE_GUARD_S=660`); the file
as run differs from the published one only in its default guard (360 s) and in comments.

## What happened

**No call gave an answer**, so there is nothing that differs from the expected answer and nothing to repeat.

- **Stopped by our setup: 90 tests (74 coverage / 16 minimal).** Each call was ended by the container's memory
  limit, at a peak of 21.3 to 21.9 GiB: on the coverage ontologies after 14 to 175 s, on the minimal ones after
  66 to 357 s. This is a limit of our setup, not an outcome of Konclude.
- **Time-outs: 13 tests (0 / 13)**, all on `w1610` (2), `w2000` (6) and `w2001` (5). Each call reached the
  deadline with 592.4 to 676.5 s of processor time (wall time 616.6 to 701.3 s), with no memory kill and no swapping
  in the container, at a peak near the container's limit.

By ontology: `w1610` 2 time-outs and 5 stopped, `w2000` 6 and 5, `w2001` 5 and 6; the seven coverage ontologies
(`c0115`, `c0190`, `c0725`, `c1148`, `c2366`, `c2487`, `c2508`) all stopped. The minimal examples ran on an AMD
Ryzen 9 5950X, the coverage ontologies on an AMD Ryzen 7 7800X3D (`../../../machines/`); since the two machines ran
different ontologies, the figures do not compare them.

## Files

| File | What |
|---|---|
| `calls.tsv` | one row per call: test, tier, machine, mode, outcome (`setup` or `timeout`), status, wall and processor seconds, peak MiB, exit code, swap-ins and memory kills |
| `<test prefix>-<ontology>/results.tsv.gz` | the runner's rows (`verdict` `error` for both kinds; `detail` says which) |
| `<…>/outcomes.tsv.gz` | the outcome per call as the protocol reads it, with its measures |
| `<…>/measure.tsv.gz` | the per-call measures (mode, processor, status `done` or `deadline`, times, peak, kills, swap) |
| `<…>/adapter-log.tsv.gz` | the adapter's line per call; a call ended at the deadline has none, since the runner stopped the adapter |

`python3 -I tools/recount_konclude_070_overshare.py` (from the repository root) rebuilds every outcome from these
files, checks the rules above and that `calls.tsv` agrees, and prints `ALL MATCH`.
