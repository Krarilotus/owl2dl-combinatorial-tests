#!/usr/bin/env python3
"""Recounts the cells of the first-run time-outs of Openllet, JFact and KM in the second run, from their time-out
population and the watch that followed it (per-test-results/second-run/<system>/timeout-population/, its README).

Usage: python3 -I tools/recount_timeout_populations.py [openllet|jfact|km]     (from the repository root)

These tests are the ones whose cell in second-run/<system>/tests.tsv.gz is Incomplete. Each takes:
- the population's class where the population answered it (three attempts: stable match -> Match, stable difference
  -> Differ, crash that reproduces -> Error, stable refusal -> Unsupported, changes between attempts -> Varies; too few
  valid attempts -> Not settled);
- else, an answer in the watch -> Match or Differ (the latest such call);
- else, a call that ran without a deadline until our stop ended it -> Time-out: a call still running when the watch
  was stopped for the night, or a watched call our stop ended (the longest such call decides);
- else, the watch's call at the largest memory grant decides (the latest at that grant): given up by the watch's own
  rule with no answer (one hour of processor time, or JFact's short form) -> Not settled; passed the memory grant
  while alone -> Memory; passed a share side by side -> Not settled;
- else, the population's class, always Not settled: no answer within 600 s and not watched afterwards; over the
  population's share; the ontology's consistency question did not finish; or the question was held while another
  question of its ontology was watched.
A call passed the memory grant when the container stopped it at its cap, it ran out of Java heap, it passed its
memory share, or it ended by signal 9 at 90 % of its grant or more without a deadline.
It checks that timeout-population/cells.tsv.gz holds exactly these cells and prints each system's cells beside the
stated values. ALL MATCH at the end.
"""

import collections
import csv
import gzip
import json
import sys

csv.field_size_limit(10**8)
SR = "per-test-results/second-run"
NS = "Not settled: "
P1 = {"stable difference": "Differ", "crash that reproduces": "Error", "stable match": "Match",
      "changes between attempts": "Varies", "stable refusal": "Unsupported"}
# stated cells of the first-run time-outs (coverage tier / minimal examples)
STATED = {
    "openllet": {"Time-out": "4/0", "Memory": "0/0", "Not settled": "286/262", "Match": "0/0", "Differ": "0/0",
                 NS + "released by the watch's rule, no answer": "26/26",
                 NS + "consistency question did not finish": "236/200",
                 NS + "held while another question was watched": "8/14",
                 NS + "passed a share side by side, not run alone": "16/22"},
    "jfact": {"Time-out": "0/4", "Memory": "29/5", "Not settled": "463/2,579", "Match": "0/0", "Differ": "0/0",
              NS + "consistency question did not finish": "306/680",
              NS + "held while another question was watched": "100/1,378",
              NS + "reached 600 s in the population, not watched afterwards": "26/298",
              NS + "passed a share side by side, not run alone": "26/157",
              NS + "released by the watch's rule, no answer": "5/66"},
    "km": {"Time-out": "4/0", "Memory": "0/0", "Not settled": "726/60", "Match": "249/8", "Differ": "0/0",
           "Match from the watch (one attempt each)": "78/0",
           NS + "consistency question did not finish": "622/52",
           NS + "passed a share side by side, not run alone": "75/8",
           NS + "held while another question was watched": "14/0",
           NS + "released by the watch's rule, no answer": "13/0",
           NS + "fewer valid attempts than the rule asks": "2/0"},
}
ok = True


def show(what, got, want):
    global ok
    same = got == want
    ok &= same
    print(f"  {what:62s} {str(got):14s} {'MATCH' if same else f'DIFFER (stated: {want})'}")


def gz_tsv(path):
    with gzip.open(path, "rt", encoding="utf-8") as f:
        yield from csv.DictReader(f, delimiter="\t")


def rec_kind(r, gib):
    if r.get("not_run"):
        return None
    if r.get("watch_released") or r.get("released_in"):
        return "released"
    if r.get("verdict") == "pass":
        return "Match"
    if r.get("verdict") == "fail":
        return "Differ"
    text = json.dumps(r)
    timed = r.get("deadline_hit") or r.get("verdict") == "timeout"
    mem = r.get("setup_stop") or "OutOfMemoryError" in text or "memory share passed" in str(r.get("void", "")) or (
        not timed and r.get("rc") in (-9, 137) and (r.get("peak_rss_mib") or 0) >= 0.9 * gib * 1024)
    if mem:
        return "memory" if r.get("mode") == "alone" else "memory-shared"
    if timed:
        return "time"
    return "other"


def cells_of(system):
    """{test: (tier, cell, source)} for the system's first-run time-outs."""
    d = f"{SR}/{system}/timeout-population"
    tests = {r["test_id"]: r["tier"] for r in gz_tsv(f"{SR}/{system}/tests.tsv.gz") if r["cell"] == "Incomplete"}
    to = {r["test_id"]: (r["gate"], r["class"]) for r in gz_tsv(f"{d}/classes.tsv.gz")}
    jobs = list(gz_tsv(f"{d}/watch/jobs.tsv.gz"))
    watch = collections.defaultdict(list)  # test -> [(kind, gib, end, label, cpu)]
    running = {}
    for j in jobs:
        lab, gib = j["label"], float(j["share_gib"])
        with gzip.open(f"{d}/watch/{lab}.calls.jsonl.gz", "rt", encoding="utf-8") as f:
            for line in f:
                if line.strip():
                    r = json.loads(line)
                    k = rec_kind(r, gib)
                    if k:
                        watch[r["test"]].append((k, gib, r.get("end", ""), lab, r.get("cpu_s") or 0.0))
    for j in jobs:
        if j["night_stop"] != "yes":
            continue
        lab, gib = j["label"], float(j["share_gib"])
        last = {}
        with gzip.open(f"{d}/watch/{lab}.night-stop.tsv.gz", "rt", encoding="utf-8") as f:
            for line in f:
                p = line.rstrip("\n").split("\t")
                if len(p) >= 6:
                    last[p[1]] = (p[0], p[4], p[5])
        stamp = max(v[0] for v in last.values()) if last else ""
        for t, v in last.items():
            if v[0][:15] >= stamp[:15] and not any(w[3] == lab for w in watch.get(t, [])):
                running[t] = (lab, gib, float(v[1]), float(v[2]))
    out = {}
    for t, tier in tests.items():
        gate, cls = to.get(t, ("", "missing"))
        ws = watch.get(t, [])
        answered = [w for w in ws if w[0] in ("Match", "Differ")]
        if cls in P1:
            cell, src = P1[cls], f"population ({cls})"
        elif cls == "incomplete":
            cell, src = NS + "fewer valid attempts than the rule asks", "population (incomplete)"
        elif answered:
            w = max(answered, key=lambda x: x[2])
            cell, src = w[0], f"{w[3]} ({w[4]:.0f} s cpu)"
        elif t in running:
            lab, gib, cpu, rss = running[t]
            cell, src = "Time-out", f"not finished at the night stop in {lab} at {gib:g} GiB, {cpu:.0f} s cpu, {rss:.0f} MiB"
        elif ws:
            stopped = [w for w in ws if w[0] == "time"]
            if stopped:
                w = max(stopped, key=lambda x: x[4])
            else:
                top = max(w[1] for w in ws)
                w = sorted([w for w in ws if w[1] == top], key=lambda x: x[2])[-1]
            cell = {"time": "Time-out", "memory": "Memory",
                    "released": NS + "released by the watch's rule, no answer",
                    "memory-shared": NS + "passed a share side by side, not run alone"}.get(w[0], "other")
            src = f"{w[3]} at {w[1]:g} GiB ({w[0]}, {w[4]:.0f} s cpu)"
        elif cls == "no answer within 600 s":
            cell, src = NS + "reached 600 s in the population, not watched afterwards", "population, 600 s"
        elif cls.startswith("pending: over its share"):
            cell, src = NS + "passed a share side by side, not run alone", "population share (1.09 or 1.47 GiB)"
        elif cls.startswith("not run: the ontology's consistency"):
            cell, src = NS + "consistency question did not finish", f"population ({cls})"
        elif cls.startswith("pending: its consistency") and gate == "deferred":
            cons = t.rsplit("-", 1)[0] + "-consistent"
            if any(w[0] in ("Match", "Differ") for w in watch.get(cons, [])):
                cell, src = NS + "consistency answered in the watch, this question not reached", \
                    f"population ({cls}); {cons} answered in the watch"
            else:
                cell, src = NS + "consistency question did not finish", f"population ({cls})"
        elif cls.startswith("not run: waiting on the ontology's watch"):
            cell, src = NS + "held while another question was watched", "population (held for the ontology's watch)"
        else:
            cell, src = "unresolved", f"population ({gate}, {cls})"
        out[t] = (tier, cell, src)
    return out


def main():
    systems = sys.argv[1:] or list(STATED)
    for system in systems:
        cells = cells_of(system)
        print(f"{system}: {len(cells):,} first-run time-outs")
        staged = {r["test_id"]: (r["tier"], r["cell"], r["source"])
                  for r in gz_tsv(f"{SR}/{system}/timeout-population/cells.tsv.gz")}
        show("timeout-population/cells.tsv.gz holds exactly these cells", staged == cells, True)
        count = collections.Counter()
        for tier, cell, src in cells.values():
            for key in (cell, "Not settled" if cell.startswith(NS) else None,
                        "Match from the watch (one attempt each)" if cell == "Match" and src.startswith("watch-") else None):
                if key:
                    count[(tier, key)] += 1
        for key, want in STATED[system].items():
            show(key, f"{count[('coverage', key)]:,}/{count[('minimal', key)]:,}", want)
        known = set(STATED[system]) | {"Varies", "Error", "Unsupported"}
        show("cells outside the stated ones", sorted({k for _, k in count} - known), [])
    print("ALL MATCH" if ok else "SOMETHING DIFFERS")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
