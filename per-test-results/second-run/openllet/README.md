# Openllet 2.6.5, second run

| Coverage tier/minimal examples | Match | Differ | Unsupported | Time-out | Error | Stopped by our setup | Incomplete | Varies |
|---|---|---|---|---|---|---|---|---|
| Openllet | 27,292/5,728 | 180/10,724 | 0/0 | 0/0 | 190/0 | 0/0 | 290/262 | 3/0 |

The 33,020 tests Openllet matched in the first run keep that outcome. The 11,097 differences and errors of the
first run ran three times each, in two jobs (`setup/a/` 6,280 tests, `setup/b/` 4,817), with 600 s per question,
15 calls side by side in a container of 8 GiB, each call with a memory share of 0.53 GiB (33,291 calls,
`calls.jsonl.gz`), through `adapters/java-second-run/check.sh` with the reasoner's own limit at 660 s. No call
reached the time limit, went over its share or reached a memory limit of ours, and no attempt was void.

- The 10,904 differences gave the same answer three times each.
- 190 errors reproduced three times each: 135 `openllet.core.exceptions.InternalReasonerException` and 55
  `java.util.ConcurrentModificationException` (the exception of the first attempt; `tests.tsv.gz` gives every attempt).
- 3 tests changed between their attempts (*Varies*): `cov-c2080-A_sub_B`, `cov-c2080-Top_sub_A` and
  `cov-c2080-Top_sub_B`, each with an `InternalReasonerException` in some attempts and "not_entailed" in the others.
- The 552 first-run time-outs (290/262) are *Incomplete* here; their time-out population and the watch give their cells (`timeout-population/`, `../README.md`).

`setup/a/` and `setup/b/`: `java.txt`, `image.txt`, `machine.txt` and `source-sha256.txt` of each job.

Files and rule: [`../README.md`](../README.md).
