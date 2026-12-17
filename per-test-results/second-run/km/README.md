# KM 2.0.2, second run

| Coverage tier/minimal examples | Match | Differ | Unsupported | Time-out | Error | Stopped by our setup | Incomplete | Varies |
|---|---|---|---|---|---|---|---|---|
| KM | 16,462/15,568 | 34/0 | 10,480/1,078 | 0/0 | 0/0 | 0/0 | 979/68 | 0/0 |

The 32,030 tests KM matched in the first run keep that outcome. The 11,592 differences and refusals of the first run
ran three times each, alone, with 300 s per question (34,776 calls, `calls.jsonl.gz`), through `adapters/km/`
(byte-identical to the adapter of the first run) and the first run's KM binary (SHA-256 `31c80bdb…`, as in
`../../km/setup.txt`), on the machine without a container; no call reached the time limit or a memory limit of ours,
and no attempt was void.

- The 34 differences answered "consistent" three times each.
- The 11,558 refusals gave the same refusal three times each (the adapter's rules for KM:
  [`../../PROTOCOL-first-run.md`](../../PROTOCOL-first-run.md)).
- Nothing changed between attempts.
- The 1,047 first-run time-outs (979/68) are *Incomplete* here; their time-out population and the watch give their cells (`timeout-population/`, `../README.md`).

`setup/`: `machine.txt` (the processor and memory; its first line, the machine's name, is left out) and
`source-sha256.txt` (the binary, the adapter and the driver, paths cut to file names).

Files and rule: [`../README.md`](../README.md).
