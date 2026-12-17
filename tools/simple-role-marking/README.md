# Two markings of composite properties, and the OWL API's profile check

`docs/grammar.md`, section 4, states that the enumerator marks the inverses of `owl:topObjectProperty` (`U`) and
`owl:bottomObjectProperty` (`⊥R`) as composite, which the list of SS §11.1 as written does not, and gives what this
changes within scope 4,4,4. This folder recounts those numbers and reruns the check behind them. The
released enumerator in `src/enumerator` is not changed: the script works on a copy.

## What it counts

1. **The two markings** (`enumerate`). A copy of `src/enumerator` gets one public function,
   `scope::within_dl_marking`, from `scope-marking.patch`: the released `within_dl` with the base marking of
   composite properties as a parameter. The datatype and hierarchy checks are the released ones. The example program
   `simple_marking.rs` goes through every set of one, two or three different axioms of scope `4,4,4` and tests it
   under the released marking (`U`, `U⁻`, `⊥R`, `⊥R⁻` composite) and under the list as written (`U` and `⊥R` only).
   It counts, per number of axioms, the sets each marking admits, before and after the reduction by the 32 renamings
   (a representative is the least of its images, as in the released function `least`), and lists every
   representative that only one marking admits (`differing.tsv`), with the size of its orbit and whether all its
   images are judged the same way.
2. **The controls** (`controls`). `sample_controls.py` draws 2,000 representatives of the complete tier from the
   dataset record's `scope-4-4-4.tsv.xz`: `random.Random(20261217).sample` over its 2,761,335 line numbers.
3. **The profile check** (`profile`). `profile/` runs the OWL 2 DL profile checker of the OWL API 5.1.20, the
   version of the release's runner (`OWL2DLProfile`), on every ontology of `differing.tsv` and on the controls, and
   counts the ontologies in the profile and the violation types named for the others. No reasoner is run.
4. **The comparison** (`check`) compares the outputs with `expected/` and prints `ALL MATCH`.

## How to run it

From the repository root, with the dataset record unpacked at `<record>`:

    bash tools/simple-role-marking/run.sh all OUT_DIR <record>

or the stages one by one: `run.sh enumerate OUT_DIR`, `run.sh controls OUT_DIR <record>`, `run.sh profile
OUT_DIR`, `run.sh check OUT_DIR`. Apart from the download caches of Cargo and Maven, the stages write into `OUT_DIR`
only: the enumerator's copy and its build, the profile project's build, and the outputs.

It needs:
- for `enumerate`: Rust through rustup, which installs the release pinned in `src/enumerator/rust-toolchain.toml`,
  and network access for Cargo to fetch the enumerator's one dependency; `patch` or `git`;
- for `controls`: Python 3 (standard library only);
- for `profile`: a JDK 21 or later and Maven, and network access for Maven to fetch the OWL API 5.1.20
  and its dependencies from Maven Central;
- for `check`: `cmp` and `sha256sum`.

## Expected output

`expected/counts.tsv`, one line per number of axioms:

| Axioms | Candidate sets | Released marking: all / representatives | List as written: all / representatives | List as written only: all / representatives |
|---:|---:|---:|---:|---:|
| 1 | 2,327,525 | 2,293,557 / 306,958 | 2,293,557 / 306,958 | 0 / 0 |
| 2 | 8,741,818 | 7,415,543 / 966,935 | 7,591,679 / 990,227 | 176,136 / 23,292 |
| 3 | 16,759,260 | 12,361,686 / 1,487,442 | 12,586,890 / 1,516,269 | 225,204 / 28,827 |
| All | 27,828,603 | 22,070,786 / 2,761,335 | 22,472,126 / 2,813,454 | 401,340 / 52,119 |

The released marking gives the complete tier exactly: 2,761,335 representatives, which stand for 22,070,786
ontologies (the orbit sizes of the representatives add up to the count before the reduction). No set is admitted by
the released marking alone (column `released_only_*`: 0). The 52,119 representatives that only the list as written
admits are in `differing.tsv` (its SHA-256 is in `expected/differing.tsv.sha256`), and every image of each is judged
the same way.

`expected/literal-only-summary.txt`: the profile checker reports all 52,119 outside the OWL 2 DL profile, 0 inside,
each for the use of a non-simple property (`UseOfNonSimplePropertyIn…`; the file counts each violation type).
`expected/controls-summary.txt`: all 2,000 controls inside the profile, 0 outside.

## How long it took

On a Linux machine with 16 hardware threads, with two cores given to it, `enumerate` took 42 s, the build with
Rust 1.99.1 included; the program itself took 33 s (one thread per number of axioms), and its resident memory
peaked at about 613 MiB. `profile` took 54 s, Maven's downloads included, in a container
with a JDK 21 and Maven 3.9.9. `controls` takes a few seconds.
