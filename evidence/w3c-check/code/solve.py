"""Run Vampire on every problem of problems/index.tsv, as the paper's procedure does, without a limit that could
decide an outcome.

Usage: solve.py VAMPIRE PROBLEMS_DIR OUT_DIR WORKERS
Per problem, as in the dataset's code/procedure/jobs/s3/run_s3.py: the prover (`vampire -t T`) and the model finder
(`vampire -sa fmb -t T`) are raced; a proof counts only with SZS status Unsatisfiable and a complete proof block, a
model only with SZS status Satisfiable and a complete FiniteModel block. Where the model finder reports Satisfiable
without a model, it runs again with `--unused_predicate_definition_removal off`.
Differences from that run, by the author's rule of 16 Dec: T = 300 s from the start (no 30 s first round), no `-m`
(Vampire's default, 131072 MB) and no prlimit. Our own deadline is T + 10 s; a process still running then is
stopped by its process group and counts as no answer. Peak RSS of each process is recorded (wait4).
Writes OUT_DIR/results.tsv and OUT_DIR/runs/<key>/<problem>.{prover,fmb,fmb2}.out.
"""
import os
import re
import signal
import subprocess
import sys
import tempfile
import time
from concurrent.futures import ThreadPoolExecutor

T = 300
GRACE = 10
SZS = re.compile(r"^%\s*SZS\s+status\s+([A-Za-z]+)", re.M)


def proof_block(s):
    return any(f"% SZS output start {k}" in s and f"% SZS output end {k}" in s
               for k in ("Proof", "Refutation", "CNFRefutation"))


def model_block(s):
    return "% SZS output start FiniteModel" in s and "% SZS output end FiniteModel" in s


def start(cmd):
    out = tempfile.TemporaryFile()
    p = subprocess.Popen(cmd, stdout=out, stderr=subprocess.STDOUT, start_new_session=True)
    return {"p": p, "out": out, "t0": time.monotonic(), "rc": None, "rss_kb": None, "secs": None, "text": None,
            "stopped": False}


def poll(r):
    if r["rc"] is not None:
        return True
    pid, status, ru = os.wait4(r["p"].pid, os.WNOHANG)
    if pid == 0:
        if time.monotonic() - r["t0"] > T + GRACE:
            stop(r)
            return True
        return False
    r["rc"] = os.waitstatus_to_exitcode(status)
    r["rss_kb"] = ru.ru_maxrss
    r["secs"] = round(time.monotonic() - r["t0"], 2)
    r["p"].returncode = r["rc"]
    r["out"].seek(0)
    r["text"] = r["out"].read().decode("utf-8", "replace")
    return True


def stop(r):
    try:
        os.killpg(r["p"].pid, signal.SIGKILL)
    except ProcessLookupError:
        pass
    pid, status, ru = os.wait4(r["p"].pid, 0)
    r["rc"] = os.waitstatus_to_exitcode(status)
    r["rss_kb"] = ru.ru_maxrss
    r["secs"] = round(time.monotonic() - r["t0"], 2)
    r["stopped"] = True
    r["out"].seek(0)
    r["text"] = r["out"].read().decode("utf-8", "replace")


def szs(r):
    m = SZS.search(r["text"] or "")
    return m.group(1) if m else ""


def solve(vampire, pdir, odir, key, stem):
    prob = os.path.join(pdir, key, stem + ".p")
    os.makedirs(os.path.join(odir, "runs", key), exist_ok=True)
    pr = start([vampire, "-t", str(T), prob])
    fm = start([vampire, "-sa", "fmb", "-t", str(T), prob])
    verdict, evidence = None, None
    while True:
        a, b = poll(pr), poll(fm)
        if a and pr["rc"] == 0 and szs(pr) in ("Unsatisfiable", "Theorem") and proof_block(pr["text"]):
            if not b:
                stop(fm)
            verdict, evidence = "inconsistent", "proof"
            break
        if b and fm["rc"] == 0 and szs(fm) in ("Satisfiable", "CounterSatisfiable") and model_block(fm["text"]):
            if not a:
                stop(pr)
            verdict, evidence = "consistent", "model"
            break
        if a and b:
            break
        time.sleep(0.05)
    fm2 = None
    if verdict is None and fm["rc"] == 0 and szs(fm) in ("Satisfiable", "CounterSatisfiable"):
        fm2 = start([vampire, "-sa", "fmb", "--unused_predicate_definition_removal", "off", "-t", str(T), prob])
        while not poll(fm2):
            time.sleep(0.05)
        if fm2["rc"] == 0 and szs(fm2) in ("Satisfiable", "CounterSatisfiable") and model_block(fm2["text"]):
            verdict, evidence = "consistent", "model2"
    # a proof and a model of the same problem would be a prover fault: both are kept and reported
    conflict = (pr["text"] and proof_block(pr["text"]) and szs(pr) == "Unsatisfiable"
                and fm["text"] and model_block(fm["text"]))
    if conflict:
        verdict, evidence = "conflict", "proof+model"
    for name, r in (("prover", pr), ("fmb", fm), ("fmb2", fm2)):
        if r is not None:
            with open(os.path.join(odir, "runs", key, f"{stem}.{name}.out"), "w", encoding="utf-8") as f:
                f.write(r["text"] or "")
    row = [key, stem, verdict or "no-answer", evidence or ""]
    for r in (pr, fm, fm2):
        if r is None:
            row += ["", "", "", "", ""]
        else:
            row += [str(r["rc"]), szs(r), str(r["secs"]), str(r["rss_kb"]), "stopped" if r["stopped"] else ""]
    return row


def main(vampire, pdir, odir, workers):
    with open(os.path.join(pdir, "index.tsv"), encoding="utf-8") as f:
        f.readline()
        items = [l.rstrip("\n").split("\t") for l in f if l.strip()]
    os.makedirs(odir, exist_ok=True)
    rows = []
    with ThreadPoolExecutor(int(workers)) as ex:
        futs = [ex.submit(solve, vampire, pdir, odir, it[0], it[2]) for it in items]
        for i, fu in enumerate(futs, 1):
            rows.append(fu.result())
            if i % 25 == 0:
                print(f"progress {i}/{len(items)}", flush=True)
    head = ["key", "problem", "verdict", "evidence"]
    for n in ("prover", "fmb", "fmb2"):
        head += [f"{n}_rc", f"{n}_szs", f"{n}_secs", f"{n}_maxrss_kb", f"{n}_stopped"]
    with open(os.path.join(odir, "results.tsv"), "w", encoding="utf-8") as f:
        f.write("\t".join(head) + "\n")
        for r in rows:
            f.write("\t".join(r) + "\n")
    print("done", len(rows))


if __name__ == "__main__":
    main(*sys.argv[1:5])
