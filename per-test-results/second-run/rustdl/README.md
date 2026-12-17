# rustdl at `6e576f59`, second run

| Coverage tier/minimal examples | Match | Differ | Unsupported | Time-out | Error | Stopped by our setup | Incomplete | Varies |
|---|---|---|---|---|---|---|---|---|
| rustdl | 7,134/11,856 | 24/48 | 20,797/4,810 | 0/0 | 0/0 | 0/0 | 0/0 | 0/0 |

The 18,990 tests rustdl matched in the first run keep that outcome. The 25,679 differences and refusals of the
first run ran three times each with 600 s per question, 15 calls side by side, each with a memory share of
0.27 GiB of the job's 4 GB (77,037 calls, `calls.jsonl.gz`), through `adapters/rustdl/` (byte-identical to the
adapter of the first run) and the first run's rustdl binary (SHA-256 `9eb07f5b…`, as in `../../rustdl/setup.txt`),
on the machine without a container. No call reached the time limit, went over its share or reached a memory limit
of ours, and no attempt was void. rustdl had no time-out in the first run, so this row is complete.

- The 72 differences gave the same answer three times each: 52 "consistent", 20 "not_entailed".
- The 25,607 refusals gave the same refusal three times each (the adapter's rules for rustdl:
  [`../../PROTOCOL-first-run.md`](../../PROTOCOL-first-run.md)).
- Nothing changed between attempts.

In 11,214 calls rustdl's parse message names the premise file under the job's working folder; that folder is written
`/tmp/` here, and nothing else in the calls is changed. `setup/`: `machine.txt` (its first line, the machine's name,
is left out) and `source-sha256.txt` (paths cut to file names).

Files and rule: [`../README.md`](../README.md).
