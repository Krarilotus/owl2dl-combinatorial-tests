# E 3.5.14 on the five problems left open: no memory limit of E's own

**Result.** E proved `cov-c1024-consistent` (SZS status `Unsatisfiable`, "Proof found!"). On the four problems of
`cov-c2854` (`B_sub_A`, `Top_sub_A`, `a_in_A`, `b_in_A`) it ended without a verdict after using 19 GiB; each output
ends with E's own lines

    % C07_19_nc_SOS_SAT001_MinMin_p005000_rr with pid … completed with status 2
    % Schedule exhausted
    % SZS status GaveUp

So E confirms 4,767 of the 4,771 refutations; four ended without a verdict.

| Problem | SHA-256 (equal to the released `.p`) | E's SZS status | Exit code | Time | Peak resident memory |
|---|---|---|---:|---:|---:|
| `evidence/coverage/c1024/consistent.p` | `1d9660cf…` | Unsatisfiable | 0 | 332 s | 19,452 MB |
| `evidence/coverage/c2854/B_sub_A.p` | `c9f8664f…` | GaveUp | 9 | 1,038 s | 19,451 MB |
| `evidence/coverage/c2854/Top_sub_A.p` | `5d392313…` | GaveUp | 9 | 977 s | 19,451 MB |
| `evidence/coverage/c2854/a_in_A.p` | `bdee0240…` | GaveUp | 9 | 968 s | 19,451 MB |
| `evidence/coverage/c2854/b_in_A.p` | `a6b61c72…` | GaveUp | 9 | 963 s | 19,451 MB |

The four problems of `cov-c2854` rest on Vampire refutations of 6 to 8 steps (`evidence/coverage/c2854/*.out`). As
refutations they have no model to check.

**How it ran.** One problem after the other, on 16 December 2026 (01:24–02:35 UTC), on a Linux machine with 16
logical processors and 48 GB of memory (`meta.txt`). E ran without `--memory-limit`, under an address-space limit of
19 GiB that we set (`prlimit --as`), and with one hour of processor time per problem. The command per problem (`run_open5.py`):

    prlimit --as=20401094656 eprover --satauto-schedule=1 --cpu-limit=3600 --error-on-empty --silent --output-level=0 <problem.p>

with a wall-clock guard of the hour plus 60 s, which stopped no run (the `killed` column is empty).

**Files.**

- `results.tsv`: as the run wrote it; per problem the file name, its SHA-256, E's SZS status, exit code, wall time
  (ms), peak resident memory (MB, from `wait4`), whether the guard stopped it, and E's last three output lines. The
  run kept these lines, not E's whole output.
- `meta.txt`: the machine's kernel, processor count and memory at the start, and the start and end times.
- `version.txt`: `eprover --version`. E was built in the run with `./configure && make` from the source of commit
  `716bee844b673fbf3b822dcd8f81132bcc80204a` (the commit of the other runs here); the binary's hash was not
  recorded.
- `run_open5.py`: the script as run (SHA-256 `2e687b845b63f37f4fc39dadd8f636b4f636a0b683098bcdc3734c26a3d53e8d`),
  with one comment's wording changed (published SHA-256
  `08e4dd56905ea4b93713005e6d2938e872262c9cafd34bc870d9842ae069c16a`).

`python3 -I tools/recount_eprover.py` checks these files against the released problems and recounts 4,767 and 4.
