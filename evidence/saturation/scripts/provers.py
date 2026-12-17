#!/usr/bin/env python3
"""Run Vampire and E on every problem, one process per processor, each under one wall-clock deadline.

Usage: python3 -I -B provers.py --problems DIR --vampire BIN --eprover BIN --out DIR --workers N --deadline S
       --mem-mb M [--only F,G] [--vampire-only]

Per problem (problems/problems.tsv lists them):
  vampire      Vampire 5.1.2 in its default mode (the record's prover pass), -t S, -m M
  eprover      E 3.5.14, --satauto-schedule=1 --print-saturated --cpu-limit=S --memory-limit=M
  vampire-sat  only where `vampire` did not end Satisfiable or Unsatisfiable: Vampire --mode casc_sat, same limits.
               Vampire 5.1.2 has no such mode: these calls end at once with a user error and are not counted.
Each process has M MB as the prover's own limit and, as a backstop, an address-space limit of twice that
(`prlimit --as`). A process stopped by a limit is recorded as such (signal, peak memory), never as an outcome.
Writes <out>/outputs/<prover>/<file>.out (stdout and stderr) and <out>/results.tsv:
  file, prover, exit, signal, szs, saturation_block, model_block, proof_block, wall_s, maxrss_mb
"""

import argparse
import os
import re
import signal
import subprocess
import threading
import time
from concurrent.futures import ThreadPoolExecutor

SZS = re.compile(r"SZS status (\w+)")


def mem_mb():
    for line in open("/proc/meminfo"):
        if line.startswith("MemTotal:"):
            return int(line.split()[1]) // 1024
    return 0


def run(cmd, out_path, deadline):
    t0 = time.monotonic()
    with open(out_path, "wb") as fh:
        p = subprocess.Popen(cmd, stdout=fh, stderr=subprocess.STDOUT, start_new_session=True)
        killer = threading.Timer(deadline + 60, lambda: os.killpg(p.pid, signal.SIGKILL))
        killer.start()
        _pid, status, ru = os.wait4(p.pid, 0)
        killer.cancel()
    try:
        os.killpg(p.pid, signal.SIGKILL)  # nothing of its group outlives it
    except ProcessLookupError:
        pass
    wall = time.monotonic() - t0
    code = os.WEXITSTATUS(status) if os.WIFEXITED(status) else ""
    sig = os.WTERMSIG(status) if os.WIFSIGNALED(status) else ""
    text = open(out_path, encoding="utf-8", errors="replace").read()
    statuses = SZS.findall(text)
    szs = statuses[-1] if statuses else "None"

    def block(name):
        return "yes" if (f"SZS output start {name}" in text and f"SZS output end {name}" in text) else "no"

    return [str(code), str(sig), szs, block("Saturation"), block("FiniteModel"),
            "yes" if ("SZS output start CNFRefutation" in text or "SZS output start Proof" in text) else "no",
            f"{wall:.1f}", str(ru.ru_maxrss // 1024)]


def main():
    ap = argparse.ArgumentParser()
    for a in ("problems", "vampire", "eprover", "out"):
        ap.add_argument("--" + a, required=True)
    ap.add_argument("--workers", type=int, required=True)
    ap.add_argument("--deadline", type=int, required=True)
    ap.add_argument("--mem-mb", type=int, required=True)
    ap.add_argument("--only", default="", help="comma-separated problem files: run only these")
    ap.add_argument("--vampire-only", action="store_true", help="default-mode Vampire only: no E, no fallback")
    a = ap.parse_args()
    listed = [l.rstrip("\n").split("\t") for l in open(os.path.join(a.problems, "problems.tsv"))][1:]
    hard = set(open(os.path.join(a.problems, "hard.txt")).read().split())
    # identical problems (the 7 minimal examples equal 7 enumerated ontologies) run once; same-as.tsv maps them
    first, files = {}, []
    with open(os.path.join(a.out, "same-as.tsv"), "w") as fh:
        fh.write("file\tsame_as\n")
        for row in sorted(listed, key=lambda r: (r[0] not in hard, r[0].startswith("w"), r[0])):
            data = open(os.path.join(a.problems, row[0]), "rb").read()
            if data in first:
                fh.write(f"{row[0]}\t{first[data]}\n")
            else:
                first[data] = row[0]
                files.append(row[0])
    if a.only:
        wanted = a.only.split(",")
        missing = [f for f in wanted if f not in files]
        if missing:
            raise SystemExit(f"--only names no distinct problem: {missing}")
        files = wanted
    # each process gets its own share of the step's memory, so one problem's growth cannot stop the others
    m = str(a.mem_mb)
    guard = ["prlimit", f"--as={2 * a.mem_mb * 1024 * 1024}"]  # backstop: twice the prover's own limit
    for d in ("vampire", "eprover", "vampire-sat"):
        os.makedirs(os.path.join(a.out, "outputs", d), exist_ok=True)
    rows, lock = [], threading.Lock()
    res_path = os.path.join(a.out, "results.tsv")
    with open(os.path.join(a.out, "limits.txt"), "w") as fh:
        fh.write(f"machine_mb={mem_mb()} per_process_mb={m} workers={a.workers} deadline_s={a.deadline}\n")

    def record(f, prover, r):
        with lock:
            rows.append([f, prover] + r)
            with open(res_path, "w") as fh:
                fh.write("file\tprover\texit\tsignal\tszs\tsaturation_block\tmodel_block\tproof_block\twall_s\tmaxrss_mb\n")
                for row in sorted(rows):
                    fh.write("\t".join(row) + "\n")

    def vampire(f):
        p = os.path.join(a.problems, f)
        r = run(guard + [a.vampire, "-t", str(a.deadline), "-m", m, p],
                os.path.join(a.out, "outputs", "vampire", f + ".out"), a.deadline)
        record(f, "vampire", r)
        if not a.vampire_only and r[2] not in ("Satisfiable", "Unsatisfiable"):
            r2 = run(guard + [a.vampire, "--mode", "casc_sat", "-t", str(a.deadline), "-m", m, p],
                     os.path.join(a.out, "outputs", "vampire-sat", f + ".out"), a.deadline)
            record(f, "vampire-sat", r2)

    def eprover(f):
        p = os.path.join(a.problems, f)
        r = run(guard + [a.eprover, "--satauto-schedule=1", "--print-saturated", f"--cpu-limit={a.deadline}",
                 f"--memory-limit={m}", p],
                os.path.join(a.out, "outputs", "eprover", f + ".out"), a.deadline)
        record(f, "eprover", r)

    with ThreadPoolExecutor(max_workers=a.workers) as ex:
        futs = []
        for f in files:
            futs.append(ex.submit(vampire, f))
            if not a.vampire_only:
                futs.append(ex.submit(eprover, f))
        for fu in futs:
            fu.result()
    print("tasks recorded:", len(rows))


if __name__ == "__main__":
    main()
