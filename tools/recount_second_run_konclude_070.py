#!/usr/bin/env python3
"""Recounts the second run's row of Konclude 0.7.0 (release build 1138) in both readings of its failed processing steps
from per-test-results/second-run/konclude-0.7.0/ (its README).

Usage: python3 -I tools/recount_second_run_konclude_070.py        (from the repository root)

Each test's cell comes from the first pass (passes/first-pass/whole/) and the phase its outcome there sent it to:
- matched in the first pass: Match;
- did not match (differed, error): three attempts (passes/attempts/side-a1..a3/), where an attempt's call that was
  asked again alone (side-a<k>-alone/) takes the alone call's outcome; three agreeing attempts give the cell, any
  other test is Varies;
- waited in the first pass (300 s with under 1 s of processor time): Waited. Its staggered rerun
  (passes/first-pass/waited-staggered/) reached the deadline with under 1 s of processor time on every call; where
  that rerun was void, the call waited again alone (passes/first-pass/waited-alone/) or in the staggered rerun of
  16 December (passes/waited/staggered/);
- void in the first pass, by the phase it went to:
  - the void tests asked three times (passes/void/a1..a3/, alone repeats as above): as the attempts above;
  - the over-share tests, once alone at the container's whole memory (overshare/<ontology>/): Time-out where the
    call reached the deadline, else Void (stopped by our setup);
  - the tests asked once alone before that phase stopped (passes/first-pass/void-alone/): Void;
  - the waiting tests rerun staggered on 16 December (passes/waited/staggered/): Waited.
Reading A: every call with an {error} line is an Error. Reading B: an error call that ended without a signal and
whose only {error} lines say a processing step failed, while its output reports the premise inconsistent, takes that
report as its answer (inconsistent; entailed for an entailment question), from the call's kept output
(raw-nonmatch.tar.gz of its phase).
It checks that tests.tsv.gz holds exactly these cells, that the tests are the 44,669 scored tests of the manifests,
the phases' conditions above, and prints both rows beside the stated values. ALL MATCH at the end.
"""

import collections
import gzip
import os
import re
import sys
import tarfile

K = "per-test-results/second-run/konclude-0.7.0"
P = f"{K}/passes"
COLS = ("pass", "fail", "unsupported", "timeout", "error", "varies", "void", "idle")
NAMES = ("Match", "Differ", "Unsupported", "Time-out", "Error", "Varies", "Void", "Waited")
STATED = {
    "A": "27,222/11,834 | 80/1,025 | 0/0 | 4/13 | 459/3,681 | 6/2 | 74/59 | 110/100",
    "B": "27,226/11,834 | 116/3,329 | 0/0 | 4/13 | 419/1,377 | 6/2 | 74/59 | 110/100",
}
STEP_RE = re.compile(r"processing step failed", re.I)
ERR_RE = re.compile(r"^\{error\}", re.I)
INCONS_RE = re.compile(r"\bis\s+inconsistent\b", re.I)
WAIT_CPU_MS = 1000
ok = True


def show(what, got, want):
    global ok
    same = got == want
    ok &= same
    print(f"{what:74s} {str(got):40s} {'MATCH' if same else f'DIFFER (stated: {want})'}")


def table(path):
    with gzip.open(path, "rt", encoding="utf-8") as f:
        head = f.readline().rstrip("\n").split("\t")
        return {r[0]: dict(zip(head, r)) for r in (ln.rstrip("\n").split("\t") for ln in f)}


def raws(path):
    out = {}
    if os.path.exists(path):
        with tarfile.open(path) as t:
            for m in t.getmembers():
                if m.isfile() and m.name.endswith(".txt"):
                    out[m.name.rsplit("/", 1)[-1][:-4]] = t.extractfile(m).read().decode("utf-8", "replace")
    return out


def phase(d):
    """{test: (outcome, exit code, kept output or None)} of one phase folder."""
    rc = {t: int(r["rc"]) for t, r in table(f"{d}/adapter-log.tsv.gz").items()}
    raw = raws(f"{d}/raw-nonmatch.tar.gz")
    return {t: (r["outcome"], rc.get(t, 0), raw.get(t)) for t, r in table(f"{d}/outcomes.tsv.gz").items()}


def reading_b(outcome, rc, raw, expected):
    if outcome != "error" or rc < 0 or raw is None:
        return outcome
    errs = [ln.strip() for ln in raw.splitlines() if ERR_RE.match(ln.strip())]
    if errs and all(STEP_RE.search(ln) for ln in errs) and INCONS_RE.search(raw):
        ans = "inconsistent" if expected in ("consistent", "inconsistent") else "entailed"
        return "pass" if ans == expected else "fail"
    return outcome


def three(t, atts, expected):
    """The three attempts' outcomes of test t in readings A and B."""
    a, b = [], []
    for side, alone in atts:
        o, rc, raw = alone[t] if t in alone else side[t]
        a.append(o)
        b.append(reading_b(o, rc, raw, expected))
    return a, b


def cell(attempts):
    return attempts[0] if len(set(attempts)) == 1 else "varies"


def build():
    """{test: (tier, question, expected, first-pass outcome, route, attempts A, attempts B, cell A, cell B)} and the
    phases' tables for the checks."""
    whole = phase(f"{P}/first-pass/whole")
    res = table(f"{P}/first-pass/whole/results.tsv.gz")
    atts = [(phase(f"{P}/attempts/side-a{k}"), phase(f"{P}/attempts/side-a{k}-alone")) for k in (1, 2, 3)]
    vatts = [(phase(f"{P}/void/a{k}"), phase(f"{P}/void/a{k}-alone")) for k in (1, 2, 3)]
    stopped = table(f"{P}/first-pass/void-alone/measure.tsv.gz")
    stagger = table(f"{P}/waited/staggered/outcomes.tsv.gz")
    over = {}
    for name in sorted(os.listdir(f"{K}/overshare")):
        if os.path.isdir(f"{K}/overshare/{name}"):
            over.update(table(f"{K}/overshare/{name}/outcomes.tsv.gz"))
    out = {}
    for t, (o, _, _) in whole.items():
        r = res[t]
        exp = r["expected"]
        a = b = []
        if o == "pass":
            route, ca, cb = "first pass", "pass", "pass"
        elif o == "idle":
            route, ca, cb = "waited", "idle", "idle"
        elif o != "void":
            route = "three attempts"
            a, b = three(t, atts, exp)
            ca, cb = cell(a), cell(b)
        elif t in vatts[0][0]:
            route = "void: three attempts"
            a, b = three(t, vatts, exp)
            ca, cb = cell(a), cell(b)
        elif t in over:
            route = "void: over-share, alone"
            ca = cb = "timeout" if over[t]["outcome"] == "timeout" else "void"
        elif t in stopped:
            route, ca, cb = "void: asked alone, phase stopped", "void", "void"
        elif t in stagger:
            route = "void: waited, staggered again"
            ca = cb = "idle" if stagger[t]["outcome"] == "idle" else "?"
        else:
            route, ca, cb = "?", "?", "?"
        out[t] = (r["tier"], r["question"], exp, o, route, a, b, ca, cb)
    return out, dict(whole=whole, atts=atts, vatts=vatts, stopped=stopped, stagger=stagger, over=over)


def main():
    cells, ph = build()
    scored = set()
    pat = re.compile(r'\s*DataPropertyAssertion\(suite:evidenceStatus :(\S+) ')
    for name in ("gold-coverage.ofn", "gold-counterexample.ofn"):
        for line in open(f"manifests/{name}", encoding="utf-8"):
            m = pat.match(line)
            if m:
                scored.add(m.group(1))
    show("tests of the first pass = the scored tests of the manifests", (len(cells), set(cells) == scored), (44669, True))
    routes = collections.Counter(c[4] for c in cells.values())
    show("tests by phase: first pass, three attempts, waited",
         (routes["first pass"], routes["three attempts"], routes["waited"]), (38431, 5203, 80))
    show("void tests by phase: three attempts, over-share, stopped, staggered, none",
         (routes["void: three attempts"], routes["void: over-share, alone"], routes["void: asked alone, phase stopped"],
          routes["void: waited, staggered again"], routes["?"]), (679, 103, 43, 130, 0))
    # every phase holds exactly the tests sent to it
    sent = lambda route: {t for t, c in cells.items() if c[4] == route}  # noqa: E731
    show("attempt phases hold exactly their tests (non-matches / void tests)",
         (all(set(s) == sent("three attempts") for s, _ in ph["atts"]),
          all(set(s) == sent("void: three attempts") for s, _ in ph["vatts"])), (True, True))
    show("over-share outcomes: setup (memory kill) or time-out, nothing answered",
         (set(ph["over"]) == sent("void: over-share, alone"), sorted({r["outcome"] for r in ph["over"].values()})),
         (True, ["setup", "timeout"]))
    st = ph["stopped"]
    waited_alone = sum(1 for r in st.values() if r["status"] == "deadline" and int(r["cpu_ms"]) < WAIT_CPU_MS)
    killed = sum(1 for r in st.values() if int(r["container_oom_kill"]) >= 1)
    show("phase stopped: tests waited alone / ended by the container's memory limit",
         (set(st) == sent("void: asked alone, phase stopped"), waited_alone, killed), (True, 20, 23))
    # the waiting tests
    stag = ph["stagger"]
    first = table(f"{P}/first-pass/waited-staggered/measure.tsv.gz")
    first_oc = table(f"{P}/first-pass/waited-staggered/outcomes.tsv.gz")
    alone = table(f"{P}/first-pass/waited-alone/measure.tsv.gz")
    waited = sent("waited")
    def waits(r):  # noqa: E306
        return r["status"] == "deadline" and int(r["cpu_ms"]) < WAIT_CPU_MS
    rerun_void = {t for t, r in first_oc.items() if r["outcome"] == "void"}
    show("waited: staggered rerun of all 80, every call waited / void ones waited again",
         (set(first) == waited and all(waits(r) for r in first.values()),
          len(rerun_void), rerun_void == (set(alone) | (set(stag) & waited)),
          all(waits(r) for r in alone.values())), (True, 74, True, True))
    stag_m = table(f"{P}/waited/staggered/measure.tsv.gz")
    show("staggered rerun of 16 December: tests, all waited",
         (len(stag), set(stag) == sent("void: waited, staggered again") | (rerun_void - set(alone)),
          all(r["outcome"] == "idle" for r in stag.values()) and all(waits(r) for r in stag_m.values())),
         (192, True, True))
    staged = table(f"{K}/tests.tsv.gz")
    same = len(staged) == len(cells) and all(
        (s.get("tier"), s.get("question"), s.get("expected"), s.get("first_pass"), s.get("route"),
         s.get("attempts_a"), s.get("attempts_b"), s.get("cell_a"), s.get("cell_b"))
        == (c[0], c[1], c[2], c[3], c[4], " ".join(c[5]), " ".join(c[6]), c[7], c[8])
        for t, c in cells.items() for s in [staged.get(t, {})])
    show("tests.tsv.gz holds each test's phase, attempts and cells", same, True)
    for r, i in (("A", 7), ("B", 8)):
        count = {tier: collections.Counter() for tier in ("coverage", "minimal")}
        for t, c in cells.items():
            count["coverage" if t.startswith("cov-") else "minimal"][c[i]] += 1
        row = " | ".join(f"{count['coverage'][k]:,}/{count['minimal'][k]:,}" for k in COLS)
        show(f"reading {r} (" + ", ".join(NAMES) + ")", row, STATED[r])
        others = {k for v in count.values() for k in v} - set(COLS)
        show(f"reading {r}: outcomes outside the columns", sorted(others), [])
    print("ALL MATCH" if ok else "SOMETHING DIFFERS")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
