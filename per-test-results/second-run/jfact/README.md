# JFact 5.0.3, second run

| Coverage tier/minimal examples | Match | Differ | Unsupported | Time-out | Error | Stopped by our setup | Incomplete | Varies |
|---|---|---|---|---|---|---|---|---|
| JFact | 27,365/13,384 | 55/729 | 0/0 | 0/0 | 43/2 | 0/0 | 492/2,588 | 0/11 |

The 40,748 tests JFact matched in the first run keep that outcome. The 841 differences and errors of the first run
ran three times each, alone, with 300 s per question and a Java heap of 18 GiB (2,523 calls, `calls.jsonl.gz`),
through `adapters/java-second-run/check.sh`; no call reached the time limit or a memory limit of ours.

- 784 differences gave the same answer three times; one test, `ce-w2171-consistent`, answered "inconsistent" three
  times and is now a match.
- 11 tests changed between their attempts (*Varies*): the consistency question of `w1481`, `w2152`, `w2235`,
  `w2240`, `w2241`, `w2313`, `w2383` and `w2387`, `Top_sub_A` of `w1194` and `w1702`, and `a_in_A` of `w1730`.
- The 45 errors are a `java.util.ConcurrentModificationException`, three times each.
- The 3,080 first-run time-outs (492/2,588) are *Incomplete* here; their time-out population and the watch give their cells (`timeout-population/`, `../README.md`).

Files and rule: [`../README.md`](../README.md).
