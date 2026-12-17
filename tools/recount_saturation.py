#!/usr/bin/env python3
"""Recount the saturation run on the 133 questions without finite witnesses from its outputs.

Usage: python3 -I tools/recount_saturation.py [REPO_ROOT]

Reads evidence/saturation/ (the 133 problem files, both runs' records and every prover output) and
docs/questions-without-finite-witnesses.tsv, rebuilds each count stated in evidence/saturation/README.md and in the
docs page's section on the prover output, and prints MATCH or DIFFER for each, then ALL MATCH or SOMETHING DIFFERS
(exit code 1).

- Questions: the docs table's column undecided_questions, 133 in all, 120 of them on the complete tier.
- Distinct ontology-question pairs: a minimal example whose ontology equals a complete-tier entry (column equals)
  is that entry's pair, so the 133 questions are 126 pairs.
- Distinct problem files: the questions whose translated files are byte-identical share one file, which ran once;
  same-as.tsv names, for each file that did not run, the file that did.
- E saturated a problem if its output's last SZS status is Satisfiable and all six clause lists of the final set
  follow it, the three "Unprocessed" lists empty and at least one clause processed.
- Vampire saturated a problem if its last SZS status is Satisfiable and its output has the whole
  "SZS output start Saturation" ... "SZS output end Saturation" block; it reached its memory limit if it printed
  "Termination reason: Memory limit".
"""

import csv
import hashlib
import os
import re
import sys

ROOT = sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EV = os.path.join(ROOT, "evidence", "saturation")
RUN1 = os.path.join(EV, "runs", "1-eight-at-once")
RUN2 = os.path.join(EV, "runs", "2-vampire-alone-14000mb")

STATED = {
    "questions / complete tier": "133 / 120",
    "distinct ontology-question pairs": "126",
    "distinct problem files": "94",
    "files equal to a file that ran (same-as.tsv)": "39",
    "minimal examples among them": "7",
    "run 1 limits": "workers=8 deadline_s=3600 per_process_mb=3600",
    "E saturated: problems / questions / complete tier": "94 / 133 / 120",
    "E final set, processed clauses min-max": "5-414",
    "E problems ended under 1 s": "90",
    "E slowest four, seconds / peak MB": "1085-2146 / 1692-2447",
    "Vampire saturated: problems / questions / complete tier": "90 / 121 / 112",
    "Vampire at its memory limit: problems / questions / complete tier": "4 / 12 / 8",
    "Vampire at its memory limit, seconds": "355-704",
    "fallback calls (invalid mode, not counted)": "4",
    "Unsatisfiable or proof in any output": "0",
    "processes ended by a signal": "0",
    "run 2 limits": "workers=1 deadline_s=3600 per_process_mb=14000",
    "run 2: the same four problems, at the memory limit again": "4 of 4",
    "run 2 seconds / peak MB": "1731-3388 / 13996-13997",
    "stricter reading: questions / complete tier": "109 / 104",
    "stricter reading, E saturated: questions / complete tier": "109 / 104",
    "stricter reading, Vampire saturated: questions / complete tier": "105 / 100",
}

SECTION = re.compile(r"^% (Processed|Unprocessed) (positive unit|negative unit|non-unit) clauses:\s*$")
CLAUSE = re.compile(r"^(cnf|fof|tff|tcf)\(")
SZS = re.compile(r"SZS status (\w+)")


def read_tsv(path):
    with open(path, encoding="utf-8", newline="") as fh:
        return list(csv.DictReader(fh, delimiter="\t"))


def text(path):
    with open(path, encoding="utf-8", errors="replace") as fh:
        return fh.read()


def last_szs(t):
    s = SZS.findall(t)
    return s[-1] if s else "None"


def e_saturated(t):
    counts = {"Processed": 0, "Unprocessed": 0}
    seen, current = set(), None
    after = t.split("SZS status", 1)[1] if "SZS status" in t else ""
    for line in after.splitlines():
        m = SECTION.match(line)
        if m:
            current = m.group(1)
            seen.add(m.groups())
        elif current and CLAUSE.match(line):
            counts[current] += 1
    ok = last_szs(t) == "Satisfiable" and len(seen) == 6 and counts["Unprocessed"] == 0 and counts["Processed"] > 0
    return ok, counts["Processed"]


def v_saturated(t):
    return (last_szs(t) == "Satisfiable" and "SZS output start Saturation" in t
            and "SZS output end Saturation" in t)


def v_memory(t):
    return "Termination reason: Memory limit" in t


def span(xs, fmt=lambda x: str(x)):
    return f"{fmt(min(xs))}-{fmt(max(xs))}" if xs else "-"


def limits(folder):
    kv = dict(p.split("=", 1) for p in text(os.path.join(folder, "limits.txt")).split())
    return f"workers={kv['workers']} deadline_s={kv['deadline_s']} per_process_mb={kv['per_process_mb']}"


def main():
    got = {}
    docs = read_tsv(os.path.join(ROOT, "docs", "questions-without-finite-witnesses.tsv"))
    questions = {}  # file name -> (complete tier?, stricter reading?, pair)
    for row in docs:
        for q in row["undecided_questions"].split(","):
            pair = (row["equals"] or row["id"], q)
            questions[f"{row['id']}__{q}.p"] = (row["part"] == "complete tier",
                                                row["owl2dl_stricter_reading"] == "yes", pair)
    got["questions / complete tier"] = f"{len(questions)} / {sum(v[0] for v in questions.values())}"
    got["distinct ontology-question pairs"] = str(len({v[2] for v in questions.values()}))

    # the problem files: hashes as listed, one per question of the docs table
    listed = read_tsv(os.path.join(EV, "problems", "problems.tsv"))
    content = {}
    for r in listed:
        with open(os.path.join(EV, "problems", r["file"]), "rb") as fh:
            data = fh.read()
        if hashlib.sha256(data).hexdigest() != r["sha256"]:
            print("HASH DIFFERS:", r["file"])
            got["problem file hashes"] = "differ"
        content[r["file"]] = data
    if set(content) != set(questions):
        print("problems.tsv and the docs table name different questions:",
              sorted(set(content) ^ set(questions))[:5])
        got["questions / complete tier"] += " (problem files differ)"
    distinct = {}
    for f in sorted(content):
        distinct.setdefault(content[f], []).append(f)
    got["distinct problem files"] = str(len(distinct))

    # same-as.tsv: each listed file equals the one that ran; the files that ran are one per distinct content
    same = {r["file"]: r["same_as"] for r in read_tsv(os.path.join(RUN1, "same-as.tsv"))}
    ran = sorted(f for f in questions if f not in same)
    ok_same = all(content[a] == content[b] and b in ran for a, b in same.items())
    ok_ran = len({content[f] for f in ran}) == len(ran) == len(distinct)
    got["files equal to a file that ran (same-as.tsv)"] = str(len(same)) + ("" if ok_same and ok_ran else " (WRONG)")
    got["minimal examples among them"] = str(sum(1 for a in same if a.startswith("w")))
    got["run 1 limits"] = limits(RUN1)

    def expand(per_file):
        qs = [q for q in questions if per_file(same.get(q, q))]
        return len(qs), sum(questions[q][0] for q in qs), qs

    res1 = read_tsv(os.path.join(RUN1, "results.tsv"))
    out = lambda run, prover, f: text(os.path.join(run, "outputs", prover, f + ".out"))

    # E
    e = {f: e_saturated(out(RUN1, "eprover", f)) for f in ran}
    nq, nc, e_qs = expand(lambda f: e[f][0])
    got["E saturated: problems / questions / complete tier"] = f"{sum(v[0] for v in e.values())} / {nq} / {nc}"
    got["E final set, processed clauses min-max"] = span([v[1] for v in e.values() if v[0]])
    e_rows = [r for r in res1 if r["prover"] == "eprover"]
    fast = [r for r in e_rows if float(r["wall_s"]) < 1.0]
    slow = [r for r in e_rows if float(r["wall_s"]) >= 1.0]
    got["E problems ended under 1 s"] = str(len(fast))
    got["E slowest four, seconds / peak MB"] = (
        f"{span([float(r['wall_s']) for r in slow], lambda x: f'{x:.0f}')} / "
        f"{span([int(r['maxrss_mb']) for r in slow])}")

    # Vampire
    v = {f: out(RUN1, "vampire", f) for f in ran}
    nq, nc, v_qs = expand(lambda f: v_saturated(v[f]))
    got["Vampire saturated: problems / questions / complete tier"] = (
        f"{sum(v_saturated(t) for t in v.values())} / {nq} / {nc}")
    mem = sorted(f for f in ran if v_memory(v[f]) and not v_saturated(v[f]))
    nq, nc, _ = expand(lambda f: f in mem)
    got["Vampire at its memory limit: problems / questions / complete tier"] = f"{len(mem)} / {nq} / {nc}"
    got["Vampire at its memory limit, seconds"] = span(
        [float(r["wall_s"]) for r in res1 if r["prover"] == "vampire" and r["file"] in mem], lambda x: f"{x:.0f}")
    sat_dir = os.path.join(RUN1, "outputs", "vampire-sat")
    fallback = sorted(os.listdir(sat_dir))
    invalid = [n for n in fallback if "casc_sat is an invalid value for mode" in text(os.path.join(sat_dir, n))]
    got["fallback calls (invalid mode, not counted)"] = str(len(invalid)) + (
        "" if len(invalid) == len(fallback) else f" of {len(fallback)}")

    # nothing hidden by the counts, both runs
    bad = 0
    for run in (RUN1, RUN2):
        for prover in ("eprover", "vampire", "vampire-sat"):
            d = os.path.join(run, "outputs", prover)
            for n in os.listdir(d):
                t = text(os.path.join(d, n))
                if ("SZS status Unsatisfiable" in t or "SZS status Theorem" in t
                        or "SZS output start CNFRefutation" in t or "SZS output start Proof" in t):
                    bad += 1
    got["Unsatisfiable or proof in any output"] = str(bad)
    res2 = read_tsv(os.path.join(RUN2, "results.tsv"))
    got["processes ended by a signal"] = str(sum(1 for r in res1 + res2 if r["signal"]))

    # run 2
    got["run 2 limits"] = limits(RUN2)
    files2 = sorted(r["file"] for r in res2 if r["prover"] == "vampire")
    again = [f for f in files2 if v_memory(out(RUN2, "vampire", f)) and last_szs(out(RUN2, "vampire", f)) == "None"]
    got["run 2: the same four problems, at the memory limit again"] = (
        f"{len(again)} of {len(files2)}" + ("" if files2 == mem else " (NOT THE SAME FOUR)"))
    got["run 2 seconds / peak MB"] = (
        f"{span([float(r['wall_s']) for r in res2], lambda x: f'{x:.0f}')} / "
        f"{span([int(r['maxrss_mb']) for r in res2])}")

    # the stricter reading of the docs page
    strict = [q for q in questions if questions[q][1]]
    got["stricter reading: questions / complete tier"] = f"{len(strict)} / {sum(questions[q][0] for q in strict)}"
    for name, qs in (("E", e_qs), ("Vampire", v_qs)):
        s = [q for q in qs if questions[q][1]]
        got[f"stricter reading, {name} saturated: questions / complete tier"] = (
            f"{len(s)} / {sum(questions[q][0] for q in s)}")

    differ = 0
    for k, want in STATED.items():
        have = got.get(k, "(not computed)")
        mark = "MATCH" if have == want else "DIFFER"
        differ += mark == "DIFFER"
        print(f"{mark}\t{k}: stated {want}, recounted {have}")
    for k in got:
        if k not in STATED:
            differ += 1
            print(f"DIFFER\t{k}: {got[k]}")
    print("ALL MATCH" if differ == 0 else "SOMETHING DIFFERS")
    sys.exit(1 if differ else 0)


if __name__ == "__main__":
    main()
