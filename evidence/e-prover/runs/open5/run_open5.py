#!/usr/bin/env python3
"""E 3.5.14 on the tiers' five problems that ran out of its 1,536 MB: no memory limit of E's own, 19 GiB of address
space, one hour each, one after the other (run side by side they filled the host's memory on 16 Dec).

Usage: python3 -I e_free.py EPROVER PROBLEM_DIR OUT_TSV
Per problem: E's SZS status, exit code, wall time and peak resident memory (from wait4).
"""

import concurrent.futures
import hashlib
import os
import re
import subprocess
import sys
import time

SZS = re.compile(r"^[#%]\s*SZS\s+status\s+(\S+)", re.MULTILINE)
LIMIT = 3600
AS_GB = 19


def run(eprover: str, path: str):
    # No memory limit of E's own; the address space is capped at what the host can give one process beside its
    # other work (AS_GB), so that E, not the job scheduler, ends a run that would need more and the result is recorded.
    cmd = ["prlimit", f"--as={AS_GB * 1024 ** 3}", eprover, "--satauto-schedule=1", f"--cpu-limit={LIMIT}",
           "--error-on-empty", "--silent", "--output-level=0", path]
    t0 = time.monotonic()
    with open(path + ".out", "w") as out:
        p = subprocess.Popen(cmd, stdout=out, stderr=subprocess.STDOUT, start_new_session=True)
        killed = False
        while True:
            pid, status, ru = os.wait4(p.pid, os.WNOHANG)
            if pid:
                break
            if time.monotonic() - t0 > LIMIT + 60:
                os.killpg(p.pid, 9)
                killed = True
            time.sleep(0.5)
    ms = int((time.monotonic() - t0) * 1000)
    text = open(path + ".out", errors="replace").read()
    m = SZS.search(text)
    tail = [x.strip() for x in text.splitlines() if x.strip()][-3:]
    return (os.path.basename(path), hashlib.sha256(open(path, "rb").read()).hexdigest(), m.group(1) if m else "NONE",
            os.waitstatus_to_exitcode(status), ms, ru.ru_maxrss // 1024, "killed" if killed else "", " | ".join(tail)[:300])


def main() -> int:
    eprover, pdir, out = sys.argv[1:4]
    probs = sorted(os.path.join(pdir, n) for n in os.listdir(pdir) if n.endswith(".p"))
    with concurrent.futures.ThreadPoolExecutor(max_workers=1) as ex, open(out, "w") as f:
        f.write("problem\tp_sha256\tszs_status\trc\telapsed_ms\tpeak_rss_mb\tkilled\tlast_lines\n")
        for r in ex.map(lambda p: run(eprover, p), probs):
            f.write("\t".join(str(x).replace("\t", " ") for x in r) + "\n")
            f.flush()
            print("\t".join(str(x) for x in r[:7]), flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())
