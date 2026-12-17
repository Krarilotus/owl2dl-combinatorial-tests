# HermiT 1.4.5.519, second run

| Coverage tier/minimal examples | Match | Differ | Unsupported | Time-out | Error | Stopped by our setup | Incomplete | Varies |
|---|---|---|---|---|---|---|---|---|
| HermiT | 27,946/16,431 | 4/283 | 0/0 | 0/0 | 5/0 | 0/0 | 0/0 | 0/0 |

The 44,377 tests HermiT matched in the first run keep that outcome. The other 292 ran three times each, alone, with
300 s per question and a Java heap of 18 GiB (876 calls, `calls.jsonl.gz`), through
`adapters/java-second-run/check.sh`. No outcome changed between attempts, and no call reached the time limit or a
memory limit of ours. The 287 differences gave the same answer three times; the 5 errors are a
`java.lang.NullPointerException` on the consistency question of `c0312`, `c0427`, `c0849`, `c2164` and `c2288`, three
times each. The row equals the first run's. Files and rule: [`../README.md`](../README.md).
