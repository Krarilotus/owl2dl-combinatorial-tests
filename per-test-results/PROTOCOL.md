# The second run: per-test results under a revised protocol

This page documents the second run of the systems on the quick core. The first run (20 s per question) keeps its
own page, [PROTOCOL-first-run.md](PROTOCOL-first-run.md), and its rows stay as they were run. This page says how
each question was put to each system, which attempts were valid, which were void and repeated, and in which order a
test's attempts are counted.

The second run removes the first run's small limits: each call has minutes, not seconds, a Java heap of 18 GiB and
the job's memory, and every test that did not match is repeated. The run has two forms. The rows of Konclude's
head, HermiT, JFact and KM ran in the first: 300 s per call, every attempt alone. The rows of rustdl and Openllet ran
in the second: ten minutes per call, side by side. Its rows are in [`second-run/`](second-run/README.md).

## How a second-run row is made

In the paper's words: "In the second run, each call of Konclude and HermiT had 300 s of wall time, start-up included,
and each call of rustdl ten minutes. […] Every test of Konclude ran in it, in a container of 22 GiB shared by the
questions that ran side by side, and each test that differed from the expected answer or was reported unsupported
ran three more times alone. For HermiT and rustdl, the tests they matched in the first run keep that outcome. Each of
the other 292 tests of HermiT ran three times alone, with a heap of 18 GiB, and each of the other 25,679 of rustdl
three times with 15 calls side by side, where a call stopped at its share of memory or ended by a crash is repeated
alone. For NRESE, every test matched in the first run and keeps that outcome."

- **Every system but Konclude** follows the rule of HermiT's, rustdl's and NRESE's rows: the tests it matched in the
  first run keep that outcome. Each test that differed from the expected answer, was reported unsupported or ended
  in an error ran three times. Each first-run time-out runs again in the system's time-out population; until that
  has run, the test is *Incomplete*.
  - HermiT and rustdl had no time-out in the first run.
  - JFact: each of its 841 other tests that did not time out ran three times alone, with a heap of 18 GiB; its 3,080
    time-outs ran in its time-out population and the watch (`second-run/README.md`).
  - KM: each of its 11,592 other tests that did not time out ran three times alone; its 1,047 time-outs ran in its
    time-out population and the watch.
  - Openllet: each of its 11,097 other tests that did not time out ran three times with 15 calls side by side; its
    552 time-outs ran in its time-out population and the watch.
- **What a kept match does and does not show.** No limit of the first run can turn a non-answer into a match: a
  time-out or a stop by a memory limit is never scored as a match. The first run started a fresh JVM for each
  question. A kept match rests on one attempt, though, so a match whose answer would change over three attempts is
  not seen.
- **When a row is complete:** when no cell rests on the first run's limits. HermiT's, rustdl's, NRESE's and
  Konclude's rows are complete; JFact's, KM's and Openllet's hold tests that are *Not settled* after their time-out populations and the
  watch (`second-run/README.md`).

## Machines and what else ran on them

This version's rows ran on an AMD Ryzen 9 5950X (16 cores, 32 logical CPUs, 31.3 GiB of memory, 8 GiB of swap);
rows that follow may also run on a second machine with 16 logical CPUs and 29.6 GiB. The machine's own operating
system and its resident agent always ran, and the job scheduler keeps part of the memory for them (it gives a job at
most 24 GB on the first machine, 22 GB on the second).

- **The 300 s form** (Konclude's head, HermiT, JFact, KM): each job held the machine alone; while it ran, no other
  job of ours started there.
- **The ten-minute form** (rustdl, Openllet): the jobs could share the machine with other jobs of ours, and did: the
  two jobs of Openllet's row and the job of rustdl's ran there at the same time. Answers do not depend on load; the
  memory of each call is bounded by its share (below).

Each job's setup records are in its system's `setup/` folder.

## One process per question

- Every question ran in a fresh process: the driver calls the released runner's own function for one test
  (`run_single_cmd_test` of `src/runsuite/run_suite.py`, v1.0.0, SHA-256 `c19af05c…96b531`, scoring unchanged), which
  starts the adapter, which starts the reasoner. For the Java systems that is one JVM per question. No state is
  carried from one question to the next.
- **Alone** (the 300 s form): one question at a time, in the job's container (the Java systems, Konclude) or on the
  machine (KM), the container limited to the job's cores.
- **Side by side, pinned** (Konclude's whole passes): one question per physical core, each pinned to that core's two
  logical CPUs, on cores 4 to 15.
- **Side by side** (the ten-minute form): every attempt runs beside others, one call per logical CPU of the job's
  cores beside a CPU left to the driver: 15 calls at once on the job's 16 CPUs for rustdl and for each Openllet
  job. The calls are pinned only when the job holds every CPU of the machine; these jobs did not, so their calls
  were not pinned. Answered calls are not repeated alone. Alone run only: a call ended by a signal, or with a memory
  or stack error in its output, in a shared pass (redone alone); a call over its memory share (below); and the reruns
  of waiting calls (below). In rustdl's and Openllet's rows there was none of these: every call ran side by side.

## Time limit and the processor-time test

- **The limit.** In the 300 s form each call had 300 s of wall time, start-up included; in the ten-minute form 600 s.
  No call in this version's rows reached its limit (the longest took 10.2 s), except in Konclude 0.7.0's
  (its README).
- **At the limit** the driver takes a thread dump of a JVM (`jcmd <pid> Thread.print`) and then ends the call's whole
  process tree.
- **"No answer" needs the processor-time test.** A call that reaches the limit counts as "no answer" only if its
  process tree used at least 0.9 of the limit in processor seconds (270 s of 300, 540 of 600), read from the
  processes' own `/proc` files, and the attempt is valid otherwise (below). A call with between 1 s and that much
  processor time is void and redone alone; if the redo is again in that band, the test is *Incomplete*. The test
  shows the processor time used, not that a core was held all the time.

## Calls that wait without working

- A call that reaches 300 s having used under 1 s of processor time is a *waiting* call. With a 600 s limit it is
  ended at 300 s and judged by this rule; it is not held ten minutes.
- **Reproduction.** The same call runs again twice, alone, for the full 300 s. If both wait again, with every thread
  of the reasoner asleep, its input the null device, no pipe, socket or file of ours open beside its own output,
  nothing swapped in during the call and nothing else of ours running, the waiting is reproduced: each of its tests
  counts as *Time-out*, and the row's note says "no answer within 300 s; the process used N s of processor time and
  was waiting".
- **A rerun that answers.** Then each waiting question runs alone on its own account: three answers count as any
  question's three attempts; waiting twice more counts as *Time-out* with the note; waiting once and answering once
  is *Varies*.
- **The call, not the ontology, is the unit.** For the Java systems every question is its own call. Konclude receives
  the premise and a command; the questions that share one command on one ontology are one call.
- **At most five waiting calls of a system are repeated:** all of them where there are no more than five, otherwise
  a sample of five drawn with seed 20261216. A waiting test of a call that was not repeated is reported in its own
  words, "waited in the shared pass, not repeated alone" or "waited in its one attempt alone, not repeated", and is
  never counted as *Time-out* or *Incomplete*.
- In this version's rows no call waited, except in Konclude 0.7.0's, made in its own form (`second-run/konclude-0.7.0/`).

## Memory

- **Java:** a heap of 18 GiB and a thread stack of 1 GiB (`-Xmx18g -Xss1g`) on both machines, one value: it leaves at
  least 2 GiB of the smaller job (22 GB) for the JVM's own needs, so no test can be stopped by our setup on one
  machine where it would not be on the other.
- **Containers:** the container's memory is the job's memory, with no swap of its own beyond it: 24 GiB for the
  HermiT and JFact job, 22 GiB for Konclude's, 8 GiB for each Openllet job (shared by its 15 calls, so there the
  container and the call's share, not the heap, bound a call). A call that runs alone ends on memory only by the
  container's own out-of-memory kill. That end, and a Java `OutOfMemoryError` for heap space, is recorded as
  *stopped by our setup*, in its own column, never voided and never the system's outcome.
- **On the machine** (rustdl, KM, which run without a container): the driver stops a call that runs alone at the
  job's memory (24 GB for KM's job), to keep the machine safe, and records it the same way.
- **Side by side:** each call has a memory share. A new call starts only while at least a quarter of the machine's
  memory is available and the running shares fit the job's memory. In the ten-minute form the share is set from the
  calls' measured peak use: 0.27 GiB of rustdl's 4 GB job, 0.53 GiB of each Openllet job's 8 GB. A call over its share
  is stopped and void, and runs alone with the job's whole memory after the system's other calls. In rustdl's and
  Openllet's rows no call went over its share (the largest call used 139 MiB).
- From 16 December 2026, 13:04, each call's process tree is the out-of-memory killer's first choice
  (`oom_score_adj` 1000), so that a call that fills the job's memory is the one stopped, and the driver that records
  it is not.
- In this version's rows no call reached a memory limit of ours, except in Konclude 0.7.0's: 113 calls were
  stopped by our setup (its README).

## Adapters

**Java** (HermiT, Openllet, JFact): `adapters/java-second-run/check.sh`, the first run's adapter with its limits
lifted: the heap above, no kill at 21 s, the reasoner's own limit 60 s above the call's limit (360 s in the 300 s
form, 660 s in the ten-minute form), so that the call's limit alone decides, and the JVM's whole standard error kept.
The released runner's `--reasoner` mode was not used.

| `check.sh` | SHA-256 | Reasoner's own limit |
|---|---|---|
| as run for HermiT and JFact | `b943c722f7d7cd8a31fa99fa45fec87201a471318afe0842930ec06b8ea7cdc2` | 360 s, in the code |
| as run for Openllet | `350a1d18fe3f140d891186a612b6be39b93626c62537efa258f2cffe88acebd9` | `RP_GUARD_S` (default 360 s), set to 660 s by the run |
| as published | `5400f0f63ac00c95f68235650e6259a64fdd9faa1472d030363729230dab3750` | as Openllet's |

The published file differs from Openllet's as run in comment lines only, and from HermiT's and JFact's also in the
line that names the reasoner's limit, which reads `RP_GUARD_S` with the same default of 360 s.

**KM and rustdl:** the released adapters `adapters/km/km_adapter.rs` (SHA-256 `76988808…`) and
`adapters/rustdl/rustdl_adapter.rs` (`a2904d33…`), byte-identical to those of the first run, with the first run's
binaries (KM `31c80bdb…`, rustdl `9eb07f5b…`; `<system>/setup/source-sha256.txt`). Neither has a time limit of its
own; KM runs at its defaults (no `--time-limit`, no `--memory-limit`).

**NRESE** did not run again: every test matched in the first run.

**Konclude:** the adapters of this run are in `adapters/konclude/`:

- `konclude_adapter_raw.py` puts each question to Konclude's command line;
- `konclude_adapter_owllink.py` puts the same question through Konclude's OWLlink interface and reads Konclude's
  output by the same rules (it loads `konclude_adapter_raw.py` from its own folder).

| File | SHA-256 as run | SHA-256 as published |
|---|---|---|
| `konclude_adapter_raw.py` | `f4269a50545f47314d3cd6401827e64366e77e2e07ad5fccc21082980823d3e5` | `7c1e75b298edea1c7537a0342381fbcef17713543d20fd5dc2b0c4bf8b2667ef` |
| `konclude_adapter_owllink.py` | `0079a0e4ae26c95384eb5b64108135c51f7e8d448f887c7d6dd33f08ba0eca77` | `22278b71d4945d7ff1f5b2c16ec796d592177b25440b33a70ab17f233d3b0247` |

The published files differ from the files as run in comment lines, where internal words were replaced or the
runner's time limit is named in place of "20 s", and in one line of code: the default of the adapter's own safety
stop on a Konclude call (`KONCLUDE_GUARD_S`) is 660 s in the published file, above the runner's default of 600 s,
and was 360 s in the file as run. The second run set the stop by hand (`KONCLUDE_GUARD_S=360` in its run script),
above its 300 s limit; no call of `8d2f7874` came near it (the longest took 190 ms). Konclude 0.7.0's phases
set it to 360 s at the 300 s limit and to 660 s at the 600 s limit.

On the command line, one Konclude process per question, always with one worker thread (`-w 1`): a consistency
question as `Konclude consistency -w 1 -i P`; `SubClassOf(C owl:Nothing)` for a named class C as `Konclude
satisfiability -w 1 -i P -x C`; any other `SubClassOf(X Y)` as `Konclude classification -w 1 -i P -o H.xml`;
`ClassAssertion(C i)` as `Konclude realisation -w 1 -i P -o T.xml`. Through OWLlink, one `Konclude owllinkfile -w 1`
process per question, whose request loads the premise, asks `IsKBSatisfiable` and, for an entailment question, one
`IsEntailed` of the conclusion axiom. The premise is passed to Konclude as a copy named `premise.fss`. The files'
headers give every rule. The command line's cells other than A_sat and B_sat come from a pass with the adapter
before its correction 5 (SHA-256 `7fd2b19877a90ff3318786647c65be1025bc387673c9e521bff73d0f1cb1155e`), which differs
only in asking A_sat and B_sat through `classification` ([`second-run/konclude-8d2f7874/`](second-run/konclude-8d2f7874/README.md)).

## What each adapter reports as "unsupported"

The released runner scores `unsupported` when the adapter's last output line is `unsupported` or `unknown`.

**Java** (`CheckEntailment` through `adapters/java-second-run/check.sh`): never. It prints `inconsistent`, `true` or
`false`; an exception is an error.

**KM and rustdl:** by the same adapters, so by the same rules as in the first run
([PROTOCOL-first-run.md](PROTOCOL-first-run.md)): a conclusion the adapter cannot ask, or a message of the reasoner's
own that it dropped, skipped or does not support part of the input, or (KM) an answer it marks as approximate or
incomplete.

**Konclude** (both adapters). A question ends `unsupported` in two cases only:

- the conclusion axiom is not one the adapter can ask (Konclude is then not started);
- a line of Konclude's output is one of these eleven messages of Konclude's own, each of which says that Konclude
  skipped, ignored or does not support a construct (`CONSTRUCT_MESSAGES` in `konclude_adapter_raw.py`; `'…'`
  stands for a name, `n` for a number):

| # | Konclude's message | Source line in Konclude's public repository, as the adapter cites it (commit `8d2f7874`; tag `v0.7.0-1138` in brackets where the adapter gives it) |
|---:|---|---|
| 1 | Skipped n HasKey axiom(s), keys are not supported and reasoning results may be incomplete. | `COWL2FunctionalJAVACCOntologyStreamParser.cpp`:66, `CConcreteOntologyRedlandTriplesDataExpressionMapper.cpp`:603 |
| 2 | Skipped HasKey axiom, keys are not supported and reasoning results may be incomplete. | `COWL2QtXMLOntologyParser.cpp`:1939, `CXMLOWL2Handler.cpp`:1379, `CXMLOWL2StreamHandler.cpp`:1829 |
| 3 | Skipped parsing of not supported datatype expression/axiom. | `CXMLOWL2StreamHandler.cpp`: lines 1820, 1823, 1847 (v0.7.0-1138: 2040, 2043, 2061) |
| 4 | Remaining not supported datatype expressions/axioms are ignored. | as 3 |
| 5 | Imports are currently not supported. | as 3 |
| 6 | Unknown or not supported datatype '…', cannot parse '…'. | `CDataLiteralNormalizerPreProcess.cpp`:997 (v0.7.0-1138: 911) |
| 7 | Ignoring cyclic definition of datatype '…'. | `CConcreteOntologyUpdateBuilder.cpp`:1618 |
| 8 | Query uses unsupported axiom types, which will be ignored. | `COptimizedComplexExpressionAnsweringHandler.cpp`: lines 1332–2318 (v0.7.0-1138: 1283–2269) |
| 9 | Ignoring not supported axiom type for IsEntailed-Query '…'. | `CConcreteOntologyQueryExtendedBuilder.cpp`:126 (both) |
| 10 | Parsing of possibly unsupported ObjectPropertyAtom failed. / … DataPropertyAtom failed. | `CXMLOWL2StreamHandler.cpp`: lines 642, 664 (v0.7.0-1138: 638, 660) |
| 11 | Not supported node '…'. | `COWL2QtXMLOntologyParser.cpp`:96 (v0.7.0-1138: 92) |

No other line makes an answer unsupported; a warning outside this list leaves the answer as given. A question ends
`error` when Konclude ended on a signal, exited with a non-zero code, wrote any `{error}` line (a parse error
included: "XML parsing error at 1:1" is an error, never unsupported), or gave no verdict or no result file; through
OWLlink also when the response holds an element whose name ends in `Error`, or fewer answers than were asked. The
adapter checks, in this order: signal, the eleven messages, `{error}` lines, exit code, then the answer.

## Which tests were repeated, and how often

- **A test that answered** (a difference, a refusal, an error) ran three times: alone in the 300 s form, side by side
  in the ten-minute form.
- **A test that reaches the limit:** one valid attempt (one that passes the processor-time test) counts as "no
  answer", for every system alike: that test shows the outcome is not ours, and repeating minutes of a fully used
  processor three times adds cost and little evidence. A sample of such tests, drawn with seed 20261216, runs again,
  reported as "of N sampled unanswered tests, K answered in a repeat".
- **Time-out populations** (the first run's time-outs of Openllet, JFact and KM): the consistency question of each
  ontology runs first; an ontology's further tests run only if its consistency question answered, otherwise they
  count as "not run, the ontology's consistency question did not finish", never as time-outs.
- **Konclude:** the whole suite in two passes side by side (command line, and OWLlink), then three attempts alone of
  each test that did not match.

## Valid and void attempts

An attempt is **void**, and never scored, if:

- it reached the limit with less processor time than the test above asks, unless our setup ended it;
- it ran beside others and its process tree went over its memory share;
- during it the call's own container or slice swapped in more than 256 pages, or (beside other calls) an
  out-of-memory kill happened there.

A void attempt is redone once, alone, with the job's whole memory. If the redo is void too, the attempt stays void,
and a test with fewer valid attempts than its rule asks is *Incomplete*. A kill or swap elsewhere on the machine is
recorded and voids nothing. In this version's rows no attempt was void, except in Konclude 0.7.0's (its README).

## The order of counting

Outcomes compared between attempts: the answer, "no answer" (the limit, after the processor-time test), a crash (the
exception named, or the exit code), a refusal (unsupported), and a stop by a memory limit of ours. For a test:

1. void attempts are dropped;
2. **Stopped by our setup**, if any valid attempt was ended by a memory limit of ours;
3. else **Incomplete**, if it has fewer valid attempts than its rule asks (a first-run time-out whose population
   has not run is counted here);
4. else **Varies**, if its valid attempts disagree: one column of its own, so that every row sums to the total;
5. else the outcome its attempts share: *Match* or *Differ* for an answer, *Error* for a crash, *Unsupported* for a
   refusal, *Time-out* for "no answer".

The paper's table (`tools/recount_outcomes.py`) names two of these otherwise and gives one beside it:
*Stopped by our setup* is *Memory* where the call ran alone under its whole grant, and *Not settled* where it passed
a share beside others and never ran alone; *Incomplete* is *Not settled*; *Varies* is given beside the table.
*Time-out* there is only a call that ran without a deadline until our stop ended it, which happened only to
first-run time-outs of Openllet, JFact and KM in the watch (`second-run/README.md`); a "no answer" that one of
our own limits ended earlier (600 s in the time-out population, or the watch's own rule) is *Not settled*.

A test the system matched in the first run keeps *Match* (above). `tools/recount_second_run.py` applies this order
to every cell, and each row's `tests.tsv.gz` gives every attempt.

## Files

This run's rows are in `per-test-results/second-run/` ([its README](second-run/README.md)), one folder per system,
each with every attempt per test and a README saying which pass and adapter gave each cell:

- `hermit/`, `jfact/`, `km/`, `rustdl/`, `openllet/`, `nrese/`, recounted by `python3 -I tools/recount_second_run.py`
  (one system: `python3 -I tools/recount_second_run.py <system>`);
- `konclude-8d2f7874/` (command line and OWLlink), recounted by `python3 -I tools/recount_second_run_konclude.py`;
- `konclude-0.7.0/` (command line, two readings), made in phases of its own form described in its README,
  recounted by `python3 -I tools/recount_second_run_konclude_070.py`;
- the paper's statement that HermiT, Openllet and JFact gave the same answers on the 218 tests of
  `docs/derivations-218.tsv`, and on the ten of `docs/derivations-10.tsv`, in each attempt of this run, recounted from
  their attempts by `python3 -I tools/recount_shared_answers.py`.

- the time-out populations and the watch of Openllet, JFact and KM (`second-run/<system>/timeout-population/`),
  recounted by `python3 -I tools/recount_timeout_populations.py`.
