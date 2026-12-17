# Saturation run: Vampire and E on the questions without finite witnesses

The 133 questions of [`docs/questions-without-finite-witnesses.md`](../../docs/questions-without-finite-witnesses.md)
have no finite witness; their expected answers rest on the written arguments of that page. This run records what two
saturation provers say about their translated problems: Vampire 5.1.2 in its default mode, as in the record's prover
passes, and E 3.5.14 under a complete strategy, one hour per problem. The docs page's section on the prover output
gives the results in words; `tools/recount_saturation.py` recounts every number from the files here.

Under a complete strategy, a saturated clause set shows that the *translated* problem is satisfiable. It is the
prover's only witness, nothing in the suite checks it, and it says nothing about the translation. For E, a run ends
with `SZS status Satisfiable` only when no clause was deleted and nothing was pruned (`PROVER/eprover.c`, the function
`classify_no_proof`, and `DOC/eprover.tex`, at the commit built); otherwise E prints `GaveUp`.

## 133 questions, 126 pairs, 94 files

- **133 questions**, 120 of them on the complete tier (the docs table's column `undecided_questions`).
- **126 distinct ontology–question pairs.** The ontologies of the 7 minimal examples equal complete-tier entries (the
  table's column `equals`), so their 7 questions are pairs already counted.
- **94 distinct problem files.** `problems/` holds one translated file per question (133, with `problems.tsv` giving
  each file's ontology, question and SHA-256). The translation maps 32 further pairs onto the file of another pair,
  for example 83659 (filler `ObjectHasValue(owl:topObjectProperty :a)`) onto 80102 (filler `owl:Thing`). Each distinct
  file ran once: 133 − 39 = 94. `same-as.tsv` names, for each of the 39 files that did not run, the identical file
  that did.

That the entries of the docs table are also 94 is a coincidence: the 94 entries are ontologies, the 94 files are
problems, and one entry can have four questions.

## How it ran

| | First run (`runs/1-eight-at-once/`) | Second run (`runs/2-vampire-alone-14000mb/`) |
|---|---|---|
| Problems | the 94 distinct files | the four Vampire did not saturate |
| Vampire 5.1.2 | `vampire -t 3600 -m 3600 P` | `vampire -t 3600 -m 14000 P` |
| E 3.5.14 | `eprover --satauto-schedule=1 --print-saturated --cpu-limit=3600 --memory-limit=3600 P` | not run |
| At once | 8 processes | 1 |
| Memory per process | 3,600 MB as the prover's own limit, and an address-space limit of twice that (`prlimit --as`) | 14,000 MB, and twice that as address space |
| Time (UTC, 16 Dec 2026) | 00:47–01:23 | 01:33–04:24 |

- The machine: Linux with 16 logical CPUs and 47 GiB of memory (`meta.txt`: `MemTotal` 49,332,060 kB). The memory
  limits are ours: eight processes at once share the machine's memory, so each got 3,600 MB.
- Vampire is the release build of 5.1.2 (`vampire-Linux-X64.zip`, SHA-256
  `133311fd46ec79e43bb36e8d6376e955094f0d7587f83053dc3e364eb269009e`; binary
  `b9bd7e666a2037920edab3ad3d5a8aeb6e290adf7410ef1ea2edafa056a9e3b1`; the run checked both). E is built from its
  source at commit `716bee844b673fbf3b822dcd8f81132bcc80204a` (tarball SHA-256
  `5ad06385f80031fbcb3a9dc8b167eec998339474b9df36748feb63874cb2d791`; binary
  `b3bc1d281a5e6a9522935affb92150d40518cd722da32b3e469639d847571d76`). `checksums.txt` and the version files give
  them as recorded.
- Where Vampire's default mode ended without `Satisfiable` or `Unsatisfiable`, the first run also called Vampire with
  `--mode casc_sat`. That is not a mode of Vampire 5.1.2: the four calls ended at once with "User error: casc_sat is
  an invalid value for mode" (`outputs/vampire-sat/`). They produced nothing and are not counted.

## Results

| | Distinct problems (94) | Questions (133) | Complete tier (120) |
|---|---:|---:|---:|
| **E**: `SZS status Satisfiable`, saturated set printed, no clause left unprocessed | **94** | **133** | **120** |
| **Vampire**: `SZS status Satisfiable`, the whole `SZS output start Saturation` … `end Saturation` block | 90 | 121 | 112 |
| Vampire: reached the memory limit we set (`Termination reason: Memory limit`) | 4 | 12 | 8 |

- **E** saturated every problem. Its final sets hold 5 to 414 processed clauses. 90 problems ended in under a second;
  the other four took 1,085 to 2,146 s (`maxrss_mb` 1,692 to 2,447).
- **Vampire** reached the limit of 3,600 MB after 355 to 704 s on the problems of 80102, 80140, 139155 and 139193 (G2,
  "exactly two"), whose files are also those of 83659, 83697, 142712, 142750 and of the minimal examples w2158, w2188,
  w2141, w2179. Alone with 14,000 MB it reached that limit again on all four, after 1,731 to 3,388 s (`maxrss_mb`
  13,996 to 13,997), in its saturation phase and with no SZS status.
- No prover reported a proof or an unsatisfiable problem in either run, and no process was ended by a signal.
- On the stricter reading of the docs page (§10: 109 questions, 104 of the complete tier), E saturated 109 and 104,
  Vampire 105 and 100.

## Files

- `problems/`: the 133 translated problems (TPTP, first-order form), `problems.tsv` (file, group, source, id,
  question, SHA-256) and `hard.txt` (the problems started first).
- `runs/<run>/results.tsv`: one row per prover call: file, prover, exit code, signal, last SZS status, whether the
  output has a whole saturation, finite-model or proof block, wall time in seconds, peak resident memory
  (`maxrss_mb`, in MiB).
- `runs/<run>/outputs/<prover>/<file>.out`: each call's whole output (standard output and standard error).
- `runs/<run>/same-as.tsv`, `limits.txt`, `meta.txt`, `checksums.txt`, the version files and `run.log`, as the run
  wrote them. Their build logs and hash-check records are not published: they name a local folder. Every hash
  check in them ended `OK`.
- `scripts/run.sh` and `scripts/provers.py`: the run's scripts. They differ from the files as run in comment lines and
  in the name of the variable for the output folder (`RUN_OUT`):

| File | SHA-256 as run (first run) | as run (second run) | as published |
|---|---|---|---|
| `run.sh` | `a3465638bc549bc6ffc30071002c97703acf07ce722c59d2ab4874ddbf4e3730` | `514e8bcd192ab5e7df5cf7c96cecbc53ad3d7cee29582a4cfa83c461faf8e62a` | `b52e76d26fe8c2bde1249d6f57ab63d46b4bc47b2c9f08d85204d4b9a9efcaf7` |
| `provers.py` | `8df827e0f26ef8efb6258145690c1f5fda7d82c5f76db3d88a4c6c2f61ce997b` | `377ba9eba93a4a6b9e92fadfd60d4bd207f2369e75ec9d7e344121c6521cf752` | `f1a9a57fd35af91fe41f159382778991bad62454faaa9a1d4127e378e0038133` |

  The second run's files add the options `--only` and `--vampire-only` and keep E's source tarball; without those
  options they run as the first run's files did.

## Reproduce

    python3 -I tools/recount_saturation.py

rebuilds every count above from the outputs and prints ALL MATCH. To run the provers again, copy `scripts/run.sh` and
`scripts/provers.py` beside `problems/` and run `RUN_OUT=<folder> bash run.sh 8 3600 3600` (it needs `curl`, a C
compiler for E, `prlimit` and Python 3).
