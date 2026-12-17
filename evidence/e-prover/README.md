# A second prover on the refutations: E 3.5.14

**Result.** E reported 4,767 of the 4,771 tests resting on a Vampire refutation unsatisfiable and none
satisfiable. The other four, `B_sub_A`, `Top_sub_A`, `a_in_A` and `b_in_A` of `cov-c2854`, ended without a verdict
after E used 19 GiB ("Schedule exhausted", `SZS status GaveUp`; [`runs/open5/`](runs/open5/README.md)). Vampire's
refutations of these four have 6 to 8 steps; as refutations they have no model to check.

This checks Vampire's verdict on the translated problems; it does not check the translation from OWL, and E's
proofs were not output or replayed (E ran with `--silent --output-level=0`; its SZS status and exit code count).

| Run | Problems | Unsatisfiable | Satisfiable | No decision |
|---|---|---:|---:|---:|
| `proved60` | all 4,771 tests resting on a Vampire refutation (`selection/proved_4771.tsv`), 60 s | 4,766 | 0 | 5 |
| `proved300` | those 5 again, 300 s | 0 | 0 | 5 |
| `open5` | those 5 again, no memory limit of E's own under a 19 GiB address-space cap, one hour each ([`runs/open5/`](runs/open5/README.md)) | 1 | 0 | 4 |
| `control60` | 300 model-backed tests, `random.Random(20261212).sample` over the 39,898 sorted ids (`selection/control_300.tsv`), 60 s | 0 | 294 | 6 |
| `control300` | those 6 again, 300 s | 0 | 0 | 6 |

The earlier runs (`proved60`, `proved300`) gave E a memory limit of 1,536 MB; at that limit five refutations
(`cov-c1024-consistent`, and the four of `cov-c2854`) ended undecided in both passes (`SZS status GaveUp`, exit 9).
The run `open5` gave those five no memory limit of E's own: E proved `cov-c1024-consistent` and ended the four of
`cov-c2854` without a verdict. The 218 tests of
the paper's section on the answers that three systems share and a proof contradicts (`selection/questions_218.tsv`) are among the 4,771; E reported all 218 unsatisfiable.

`runs/<run>_results.tsv`: per problem the SZS status, exit code and time; `runs/<run>_summary.txt`: counts;
`runs/<run>_nodecision_outputs.txt`: E's output where it decided nothing. The problems are the suite's own
`evidence/<tier>/<oid>/<q>.p`, unchanged.

**Prover.** E 3.5.14 "Countess Grey" (`716bee844b673fbf3b822dcd8f81132bcc80204a`), built with `./configure && make`
from https://wwwlehre.dhbw-stuttgart.de/~sschulz/WORK/E_DOWNLOAD/V_3.5/E.tgz (archive SHA-256
`56d1e5f0736b56ba9b3012a200f35d3e6bdef23ea54ef76f8ba83a68669efe83`; the download page calls it 3.5.15, the build
reports 3.5.14); binary SHA-256 `cb1c695189b8f2708158776bedd0c640f1eebb650a9b53f79489b76c06caaab8` (gcc 15.2.0,
x86-64).

**Command per problem** in the four earlier runs (`scripts/run_prover_batch.py`; `open5`'s command is in its own README):

    prlimit --as=2147483648 eprover --satauto-schedule=1 --cpu-limit=<60|300> --memory-limit=1536 --error-on-empty --silent --output-level=0 <problem.p>

with a wall-clock guard of the time limit plus 20 s.
