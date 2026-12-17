# Konclude at commit `8d2f7874`, second run: command line and OWLlink

Per-test results of the second run ([`../../PROTOCOL.md`](../../PROTOCOL.md)) for Konclude built from
https://github.com/konclude/Konclude at commit `8d2f7874686f86d422ea093e7bea7c36f76d1c52`, on all 44,669 scored
tests, once through Konclude's command line and once through its OWLlink interface. Every test that did not match
was run three more times, each alone; no test changed between its attempts. These passes ran with 300 s per
question, before the second run's limit became 600 s; no call reached that limit (no time-out in any pass or
attempt; the longest call took 190 ms).

| Interface (coverage tier/minimal examples) | Match | Differ | Unsupported | Time-out | Error |
|---|---|---|---|---|---|
| Command line | 12,507/13,932 | 1/6 | 15,447/2,776 | 0/0 | 0/0 |
| OWLlink | 12,508/13,938 | 0/0 | 15,447/2,776 | 0/0 | 0/0 |

`python3 -I tools/recount_second_run_konclude.py` rebuilds both rows from the passes' tables and prints `ALL MATCH`.

**Which cells came from which pass and adapter:**

- Command line, every question except A_sat and B_sat (36,867 tests): pass `passes/command-line-pass/` and its
  attempts alone, adapter SHA-256 `7fd2b19877a90ff3318786647c65be1025bc387673c9e521bff73d0f1cb1155e`. This adapter
  is the one in `adapters/konclude/konclude_adapter_raw.py` before its correction 5 and differs from it only in
  asking A_sat and B_sat through `classification`.
- Command line, A_sat and B_sat (7,802 tests): pass `passes/command-line-sat-pass/`, its attempts alone in
  `passes/command-line-sat-alone/`, adapter `adapters/konclude/konclude_adapter_raw.py` (SHA-256 as run
  `f4269a50545f47314d3cd6401827e64366e77e2e07ad5fccc21082980823d3e5`), which asks them by `satisfiability -x`. The
  same 7,802 tests' rows of `command-line-pass` stay in its folder; none of their outcomes differs from this pass's.
- OWLlink, all 44,669 tests: pass `passes/owllink-pass/`, its attempts alone in `passes/owllink-alone/`, adapter
  `adapters/konclude/konclude_adapter_owllink.py` (SHA-256 as run
  `0079a0e4ae26c95384eb5b64108135c51f7e8d448f887c7d6dd33f08ba0eca77`, with `konclude_adapter_raw.py` above).

**Files.**

- `<interface>/tests.tsv.gz`: one row per test, sorted by test id: `test_id, tier, question, expected, pass` (the
  pass that gives the cell), `outcome_in_pass, answer_in_pass, attempt_1_alone, attempt_2_alone, attempt_3_alone`
  (empty for a test that matched in the pass), `outcome` (the cell: the three attempts' outcome where they agree,
  else the pass's).
- `passes/<pass>/<phase>/` (`whole` is the pass over all its tests; `alone-a1` to `alone-a3` the three attempts alone):
  - `outcomes.tsv.gz`: per call the outcome, the runner's verdict, the answer, the measurement status, wall and
    processor time (ms), peak resident memory (kB), exit code, pages swapped in and kill counters during the call;
  - `measure.tsv.gz`: the same calls as measured (alone or several at once, the core, the wait for admission);
  - `results.tsv.gz`: the released runner's rows (`src/runsuite/run_suite.py`, v1.0.0, SHA-256 `c19af05c…96b531`);
  - `adapter-log.tsv.gz`: the adapter's line per call (exit code, outcome, warning and error line counts, the line
    that decided an unsupported or error outcome, the first non-info lines).
- `setup/`: the binary's SHA-256 (`c6f9bec7…`, the same in every pass), the commit, the toolchain (g++ 13.3.0, Qt
  5.15.13 from Ubuntu 24.04's packages), the container image of each pass, and `machine.txt` (the cores the calls
  were pinned to, each core's two logical CPUs, the container's memory line in bytes, its CPU quota, `MemTotal` and
  `SwapTotal`).

Every unsupported outcome here is Konclude's own message "Skipped N HasKey axiom(s), keys are not supported and
reasoning results may be incomplete." (the first of the eleven messages in `PROTOCOL.md`), in the pass and in all
three attempts alone.
