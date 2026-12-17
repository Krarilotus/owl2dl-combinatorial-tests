#!/usr/bin/env python3
"""Recounts the paper's table of outcomes per test, which holds the second run's rows, and, with --first-run, the
first run's eight rows, from per-test-results/.

Usage: python3 -I tools/recount_outcomes.py                       (from the repository root)
       python3 -I tools/recount_outcomes.py --first-run [--as-run]

The paper's table (default). Each row is a system's second-run cells (per-test-results/PROTOCOL.md, "How a
second-run row is made"): for HermiT, rustdl and the other systems the column `cell` of
per-test-results/second-run/<system>/tests.tsv.gz, for Konclude at commit 8d2f7874 the column `outcome` of
second-run/konclude-8d2f7874/command-line/tests.tsv.gz (the paper's row shows the command-line answers). That these
cells follow from the calls is checked by tools/recount_second_run.py and tools/recount_second_run_konclude.py; this
script counts them. For Openllet, JFact and KM a first-run time-out, Incomplete in tests.tsv.gz, takes its cell from
second-run/<system>/timeout-population/cells.tsv.gz (Time-out, Memory, a part of Not settled, or an answer), which
tools/recount_timeout_populations.py checks. Warned is a Match or Differ cell that came with a warning: for the
systems other than Konclude, by the first run's rule on the first run's row of the same test (a non-empty detail
column, PROTOCOL-first-run.md, "Warned"); for Konclude, a {warning} line in the adapter log of the pass that gives the
cell (passes/<pass>/whole/). Varies is no column of the table; it is printed after the row and compared there.

With --first-run: the first run's rows (per-test-results/<system>/results.tsv.gz, the released runner's per-test rows
in --cmd mode, 20 s per question; per-test-results/PROTOCOL-first-run.md). Konclude 0.7.0's row is scored by the
adapter's general rule: it is recounted from results-rescored.tsv.gz, which tools/rescore_konclude.py writes from the
files as run (PROTOCOL-first-run.md, "Scoring: the general rule"). With --as-run it also prints that row from
results.tsv.gz as the run wrote it (--as-run alone implies --first-run). Warned there: a match or difference whose process wrote to standard error beyond
fixed start-up output, i.e. a non-empty detail column; for Konclude, which logs to standard output, a match or
difference whose adapter-log.tsv.gz line counts a logged warning.

Prints per system, each as coverage tier/minimal examples, beside the stated row with MATCH or DIFFER, after checking
that every scored test of the manifests is present exactly once: for the paper's table match, differ, unsupported,
time-out, error, memory, not settled and warned; for the first run match, differ, unsupported, time-out, error and
warned. Exit 0 only when every stated row matches.
"""

import collections
import gzip
import re
import sys

COLS = ["match", "differ", "unsupported", "time-out", "error", "warned"]
PAPER_COLS = ["match", "differ", "unsupported", "time-out", "error", "memory", "not settled", "warned"]
MAP = {"pass": "match", "fail": "differ", "unsupported": "unsupported", "timeout": "time-out", "error": "error"}
CELL = {"Match": "match", "Differ": "differ", "Unsupported": "unsupported", "Time-out": "time-out", "Error": "error",
        "Memory": "memory"}
TEST = re.compile(r"^\s*ClassAssertion\(test:(ConsistencyTest|InconsistencyTest|PositiveEntailmentTest|NegativeEntailmentTest)\s+:((cov|ce)-[a-z][0-9]+-\w+)\)\s*$")
SR = "per-test-results/second-run"
TIMEOUT_POPULATION = {"openllet", "jfact", "km"}  # first-run time-outs resolved in timeout-population/cells.tsv.gz
# The paper's table of outcomes per test: the second run's rows (coverage tier / minimal examples), and the tests
# whose attempts varied (no column of the table).
PAPER = [
    ("hermit", "HermiT 1.4.5.519", "27,946/16,431 4/283 0/0 0/0 5/0 0/0 0/0 0/0", "0/0"),
    ("openllet", "Openllet 2.6.5", "27,292/5,728 180/10,724 0/0 4/0 190/0 0/0 286/262 1,326/75", "3/0"),
    ("jfact", "JFact 5.0.3", "27,365/13,384 55/729 0/0 0/4 43/2 29/5 463/2,579 0/0", "0/11"),
    ("km", "KM 2.0.2", "16,711/15,576 34/0 10,480/1,078 4/0 0/0 0/0 726/60 0/0", "0/0"),
    ("rustdl", "rustdl 6e576f59", "7,134/11,856 24/48 20,797/4,810 0/0 0/0 0/0 0/0 390/471", "0/0"),
    ("konclude-8d2f7874", "Konclude 8d2f7874", "12,507/13,932 1/6 15,447/2,776 0/0 0/0 0/0 0/0 405/4,659", "0/0"),
]
FIRST_RUN = {  # the first run's rows (coverage tier / minimal examples)
    "hermit": ("HermiT 1.4.5.519", "27,946/16,431 4/283 0/0 0/0 5/0 0/0"),
    "openllet": ("Openllet 2.6.5", "27,292/5,728 180/10,724 0/0 290/262 193/0 1,326/75"),
    "jfact": ("JFact 5.0.3", "27,365/13,383 55/741 0/0 492/2,588 43/2 0/0"),
    "nrese": ("NRESE 1.5.0", "27,955/16,714 0/0 0/0 0/0 0/0 0/0"),
    "rustdl": ("rustdl 6e576f59", "7,134/11,856 24/48 20,797/4,810 0/0 0/0 390/471"),
    "km": ("KM 2.0.2", "16,462/15,568 34/0 10,480/1,078 979/68 0/0 0/0"),
    "konclude-0.7.0": ("Konclude 0.7.0", "27,211/11,830 81/1,026 2/3 192/173 469/3,682 0/0"),
    "konclude-189a00b1": ("Konclude 189a00b1", "12,353/13,262 7/363 15,365/2,777 112/295 118/17 10/0"),
}
FILE = {"konclude-0.7.0": "results-rescored.tsv.gz"}  # the row's file where it is not results.tsv.gz
AS_RUN = {"konclude-0.7.0": ("Konclude 0.7.0 as run", "27,215/11,830 127/3,905 2/3 192/173 419/803 0/0")}
LOGGED = {"konclude-0.7.0", "konclude-189a00b1"}  # Warned from the adapter's log (Konclude logs to standard output)


def table(path):
    with gzip.open(path, "rt", encoding="utf-8") as f:
        head = f.readline().rstrip("\n").split("\t")
        for line in f:
            yield dict(zip(head, line.rstrip("\n").split("\t")))


def tier(test_id):
    return "coverage" if test_id.startswith("cov-") else "minimal"


def manifest_ids():
    ids = set()
    for m in ("counterexample", "coverage"):
        with open(f"manifests/gold-{m}.ofn", encoding="utf-8") as f:
            for line in f:
                g = TEST.match(line)
                if g:
                    ids.add(g.group(2))
    return ids


def fmt(count, cols=COLS):
    return " ".join(f"{count['coverage'][c]:,}/{count['minimal'][c]:,}" for c in cols)


def first_run_row(system, name):
    rows = {r["test_id"]: r for r in table(f"per-test-results/{system}/{name}") if r.get("verdict") != "observation"}
    warned = set()
    if system in LOGGED:
        warned = {r["test_id"] for r in table(f"per-test-results/{system}/adapter-log.tsv.gz") if int(r["warning_lines"]) > 0}
    count = collections.defaultdict(collections.Counter)
    for r in rows.values():
        c = MAP.get(r["verdict"], "error")
        count[tier(r["test_id"])][c] += 1
        if c in ("match", "differ") and (r["test_id"] in warned if system in LOGGED else r.get("detail", "")):
            count[tier(r["test_id"])]["warned"] += 1
    return set(rows), count, {}


def second_run_row(system):
    count = collections.defaultdict(collections.Counter)
    other = collections.Counter()
    if system.startswith("konclude"):
        k = f"{SR}/{system}"
        logs = {}
        cells = list(table(f"{k}/command-line/tests.tsv.gz"))
        for p in {r["pass"] for r in cells}:
            logs[p] = {r["test_id"]: r for r in table(f"{k}/passes/{p}/whole/adapter-log.tsv.gz")}
        for r in cells:
            c = MAP.get(r["outcome"], "error")
            count[tier(r["test_id"])][c] += 1
            if c in ("match", "differ") and int(logs[r["pass"]].get(r["test_id"], {}).get("warning_lines") or 0) > 0:
                count[tier(r["test_id"])]["warned"] += 1
        return {r["test_id"] for r in cells}, count, other
    first = {r["test_id"]: r for r in table(f"per-test-results/{system}/results.tsv.gz")}
    resolved = {}
    if system in TIMEOUT_POPULATION:
        resolved = {r["test_id"]: r["cell"] for r in table(f"{SR}/{system}/timeout-population/cells.tsv.gz")}
    ids = set()
    for r in table(f"{SR}/{system}/tests.tsv.gz"):
        ids.add(r["test_id"])
        cell = resolved.get(r["test_id"], r["cell"]) if r["cell"] == "Incomplete" else r["cell"]
        if cell.startswith("Not settled"):
            cell = "Not settled"
        c = CELL.get(cell, "not settled" if cell == "Not settled" else None)
        if c is None:
            other[f"{tier(r['test_id'])} {cell}"] += 1
            continue
        count[tier(r["test_id"])][c] += 1
        f = first.get(r["test_id"], {})
        if c in ("match", "differ") and f.get("verdict") in ("pass", "fail") and f.get("detail", ""):
            count[tier(r["test_id"])]["warned"] += 1
    return ids, count, other


def main():
    want = manifest_ids()
    args = sys.argv[1:]
    ok = True
    if "--first-run" in args or "--as-run" in args:
        todo = [(lab, st, None, lambda s=s, n=FILE.get(s, "results.tsv.gz"): first_run_row(s, n))
                for s, (lab, st) in FIRST_RUN.items()]
        if "--as-run" in args:
            todo += [(lab, st, None, lambda s=s: first_run_row(s, "results.tsv.gz")) for s, (lab, st) in AS_RUN.items()]
        cols = COLS
        print("The first run's rows (20 s per question; per-test-results/PROTOCOL-first-run.md).")
    else:
        todo = [(lab, st, var, lambda s=s: second_run_row(s)) for s, lab, st, var in PAPER]
        cols = PAPER_COLS
        print("The paper's table of outcomes per test: the second run's rows (per-test-results/PROTOCOL.md).")
    print("Each cell is coverage tier/minimal examples. Warned counts the matches and differences that came with a")
    print("logged warning again, so it overlaps match and differ.")
    print(f"{'':22s} {', '.join(cols) + ': coverage/minimal':74s}")
    for label, stated, varies, make in todo:
        ids, count, other = make()
        got = fmt(count, cols)
        cover = ids == want
        extra = "" if cover else f"  [tests: {len(ids)} present, {len(want)} scored]"
        same = got == stated and cover
        if varies is not None:
            got_var = f"{other.pop('coverage Varies', 0):,}/{other.pop('minimal Varies', 0):,}"
            same &= got_var == varies
            extra += f"  varies {got_var}" + ("" if got_var == varies else f" (stated {varies})")
        if other:
            same = False
            extra += "  [other cells: " + ", ".join(f"{k} {v:,}" for k, v in sorted(other.items())) + "]"
        ok &= same
        print(f"{label:22s} {got:74s} {'MATCH' if same else 'DIFFER (stated ' + stated + ')'}{extra}")
    print("ALL MATCH" if ok else "SOMETHING DIFFERS")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
