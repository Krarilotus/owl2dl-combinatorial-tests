# Seven tests on which Konclude's two interfaces give different answers

On seven tests of the quick core, Konclude built from its public repository at commit
`8d2f7874686f86d422ea093e7bea7c36f76d1c52` (15 Dec 2026) answers *not entailed* through its command line and
*entailed* through its OWLlink interface. The expected answer is *entailed*; the OWLlink answers equal it. This folder
holds, for these seven tests and two controls, every call's exact command, exit status and full output, the files
Konclude wrote, and the tables read from them. It states what each interface answered; it claims no cause.

## The tests

Each asks whether `owl:Thing` is a subclass of a named class X; the expected answer of each is *entailed*, backed
by the suite's proof under `evidence/` (by test id).

| Test | The premise's axiom that matters | Question |
|---|---|---|
| `ce-w0421-Top_sub_A` | `DisjointUnion(:A … ObjectHasValue(owl:topObjectProperty :i))` | owl:Thing ⊑ A |
| `ce-w0480-Top_sub_A` | `DisjointUnion(:A DataExactCardinality(1 :d rdfs:Literal) ObjectHasValue(owl:topObjectProperty :a))` | owl:Thing ⊑ A |
| `ce-w0481-Top_sub_A`, `ce-w1175-Top_sub_A`, `ce-w1237-Top_sub_A`, `ce-w1238-Top_sub_A` | the same pattern | owl:Thing ⊑ A |
| `cov-c3210-Top_sub_B` | the same pattern, class B | owl:Thing ⊑ B |
| control `ce-w0034-Top_sub_A`, control `ce-w0037-Top_sub_A` | other premises with the same question and expected answer | owl:Thing ⊑ A |

None of the seven ontologies is among the 556 ontologies of this suite that Konclude's developers added to their
conformance tests in pull request 57 (merge commit `ae9bc686`; folder `Tests/cases/owl2dl-combinatorial/`, 520
minimal examples and 36 coverage ontologies): no file name or file content in that folder names any of them, at the
merge commit or at `8d2f7874`, where the folder is unchanged.

Why *entailed* (w0480 as the example): `ObjectHasValue(owl:topObjectProperty :a)` holds for every individual of
every model, since the universal object property links each one to `:a`; so it is equivalent to owl:Thing. The
`DisjointUnion` makes A the union of its parts, one of which is therefore owl:Thing.

## How each call was made

Each state ran in a fresh `ubuntu:24.04` container, one call at a time, with nothing else of the run beside it,
through `inner-seven.sh` (this folder mounted at `/kit`, an empty folder at `/out`):

    bash /kit/inner-seven.sh head       # or: release

| State | Built as | Binary SHA-256 |
|---|---|---|
| `head` | `git clone https://github.com/konclude/Konclude.git`, `git checkout 8d2f7874`, `qmake -o Makefile KoncludeWithoutRedland.pro`, `make` | `head/binary.txt` (`c6f9bec7…`) |
| `release` | `Konclude-v0.7.0-1138-Linux-x64-GCC-Static-Qt5.12.10.zip` from the project's v0.7.0 release page, its SHA-256 checked (`release/zip-sha.txt`) | `release/binary.txt` |

The premise of each test is `cases/<test>.ofn`, written from the suite's manifests; `cases/<test>-request.xml` is
its OWLlink request, in the form of Konclude's own conformance cases (`Tests/cases/owl2dl-combinatorial/` at
8d2f7874): `CreateKB`, `LoadOntologies` with the premise, `IsKBSatisfiable`, then `IsEntailed` for A ⊑ ⊥, A ⊑ B,
B ⊑ ⊥, B ⊑ A, owl:Thing ⊑ A, owl:Thing ⊑ B, A(a), B(a), A(b) and B(b), then `ReleaseKB`. `<state>/cases.sha256`
holds the hashes of the files as the run read them.

| Interface | Command (premise and request under `/work/c/`) | Attempts |
|---|---|---|
| command line (the route of the release's Konclude rows) | `Konclude classification -w 1 -i <test>.ofn -o <test>-aN.xml` | 3 |
| OWLlink | `Konclude owllinkfile -w 1 -i <test>-request.xml -o <test>-aN-response.xml` | 3 |
| OWLlink with Konclude's default workers | `Konclude owllinkfile -i <test>-request.xml -o <test>-response.xml` | 1 |

Each call's log (`<state>/cli/<test>-aN.txt`, `<state>/owllink/<test>-aN.txt`, `<state>/owllink-default/<test>.txt`)
starts with the command line and ends with the exit status (`rc=`); beside it is the class hierarchy file
(`cli/<test>-aN.xml`) or the OWLlink response (`*-response.xml`) exactly as Konclude wrote it. `<state>/status.txt`
lists each build step's exit status and `<state>/commit.txt` the commit (hash and date).

## What each interface answered

`answers-<state>.tsv`: one row per call (test, interface, attempt, exit status, the answer to owl:Thing ⊑ X, the
warning or error lines, the log file relative to `<state>/`). `answers-<state>-owllink-all.tsv`: every OWLlink
answer to each of the eleven questions beside the expected answer.

**At 8d2f7874 (`head/`)**, exit status 0 on every call:

| Tests | Command line, 3 attempts | OWLlink `-w 1`, 3 attempts | OWLlink default, 1 attempt |
|---|---|---|---|
| each of the seven | not entailed, 3 of 3 (21 calls) | entailed, 3 of 3 (21 calls) | entailed (7 calls) |
| each control | entailed, 3 of 3 | entailed, 3 of 3 | entailed |

All 396 OWLlink answers of these calls (9 ontologies × 11 questions × 4 calls) equal the expected answers. Every
call of both interfaces, the controls' included, prints Konclude's log line "Representative cache has incompletely
processed individuals although individual computation finished and ontology is consistent."

The class hierarchy files (OWL/XML; their axioms written here in Functional-Style notation) show the difference: in
the controls' files Konclude writes
`EquivalentClasses(owl:Thing :A)`; in the seven's files it writes `SubClassOf(:A owl:Thing)` (or `:B`) and no such
equivalence (for example `head/cli/ce-w0480-Top_sub_A-a1.xml`). The adapter reads owl:Thing ⊑ X as entailed exactly
when X is reachable from owl:Thing over the file's `SubClassOf` and `EquivalentClasses` axioms
(`adapters/konclude/konclude_adapter.py`, function `hierarchy`), so the command line's answer is the file's content.

**At v0.7.0-1138 (`release/`)**, for the record: both interfaces answer `ce-w0480`, `ce-w0481`, `ce-w1237`,
`ce-w1238` and the controls *entailed* on every call, and end with exit status 139 (a core dump) on every call of
`ce-w0421`, `ce-w1175` and `cov-c3210`. At 0.7.0 the two interfaces do not differ on these nine tests; the 264
OWLlink answers it gave equal the expected answers.

**In the release's rows:** `konclude-189a00b1/results.tsv.gz` (the command line at commit `189a00b1`) records the
seven as differences (`not_entailed`) and the two controls as matches; `konclude-0.7.0/results-rescored.tsv.gz`
records the four as matches and the three as errors.
