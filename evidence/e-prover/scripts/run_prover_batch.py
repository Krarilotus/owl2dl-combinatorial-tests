#!/usr/bin/env python3
"""Run E Prover in parallel over a TSV list of TPTP .p files with strict per-process
time and memory caps, recording exact SZS status, timings, disagreements, and no-decisions.
"""

from __future__ import annotations

import argparse
import collections
import concurrent.futures
import csv
import os
import pathlib
import re
import signal
import subprocess
import time

SZS_RE = re.compile(r"^[#%]\s*SZS\s+status\s+(\S+)", re.MULTILINE)
UNSAT_STATUSES = {"Unsatisfiable", "Theorem", "ContradictoryAxioms"}
SAT_STATUSES = {"Satisfiable", "CounterSatisfiable"}


def classify_szs(szs: str, rc: int) -> tuple[str, str]:
    if szs in UNSAT_STATUSES:
        if rc == 0:
            return "unsatisfiable", szs
        return "no_decision", f"{szs}_nonzero_rc_{rc}"
    if szs in SAT_STATUSES:
        if rc in (0, 1):
            return "satisfiable", szs
        return "no_decision", f"{szs}_bad_rc_{rc}"
    return "no_decision", szs


def first_interesting_line(text: str) -> str:
    for line in text.splitlines():
        s = line.strip()
        if not s:
            continue
        if "Error" in s or "error" in s or "SZS status" in s or "Failure" in s or "limit" in s:
            return s[:240]
    for line in text.splitlines():
        s = line.strip()
        if s:
            return s[:240]
    return ""


def run_one(
    row: dict[str, str],
    eprover: str,
    prob_root: pathlib.Path,
    timeout_s: int,
    mem_mb: int,
    as_mb: int,
) -> dict[str, object]:
    p_abs = str(prob_root / row["p_relpath"])
    cmd = [
        "prlimit",
        f"--as={as_mb * 1024 * 1024}",
        eprover,
        "--satauto-schedule=1",
        f"--cpu-limit={timeout_s}",
        f"--memory-limit={mem_mb}",
        "--error-on-empty",
        "--silent",
        "--output-level=0",
        p_abs,
    ]
    t0 = time.monotonic()
    wall_timed_out = False
    proc = subprocess.Popen(
        cmd,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
        start_new_session=True,
    )
    try:
        stdout, stderr = proc.communicate(timeout=timeout_s + 20)
        rc = proc.returncode
    except subprocess.TimeoutExpired:
        wall_timed_out = True
        try:
            os.killpg(proc.pid, signal.SIGKILL)
        except ProcessLookupError:
            pass
        stdout, stderr = proc.communicate()
        rc = -9

    elapsed_ms = int((time.monotonic() - t0) * 1000)
    combined = stdout + ("\n--- STDERR ---\n" + stderr if stderr.strip() else "")

    m = SZS_RE.search(stdout) or SZS_RE.search(stderr)
    szs = m.group(1) if m else ("WallTimeout" if wall_timed_out else "NONE")
    status_class, reason = classify_szs(szs, rc)
    detail = first_interesting_line(stderr if stderr.strip() else stdout)

    return {
        "row": row,
        "status_class": status_class,
        "szs_status": szs,
        "reason": reason,
        "rc": rc,
        "elapsed_ms": elapsed_ms,
        "detail": detail,
        "output": combined,
    }


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--eprover", required=True)
    ap.add_argument("--problems-root", required=True)
    ap.add_argument("--tsv", required=True)
    ap.add_argument("--prefix", required=True)
    ap.add_argument("--expected", choices=("unsat", "not_unsat"), required=True)
    ap.add_argument("--timeout", type=int, required=True)
    ap.add_argument("--mem-mb", type=int, default=1536)
    ap.add_argument("--as-mb", type=int, default=2048)
    ap.add_argument("--workers", type=int, default=8)
    ap.add_argument("--out", required=True)
    args = ap.parse_args()

    out_dir = pathlib.Path(args.out)
    prob_root = pathlib.Path(args.problems_root)

    with open(args.tsv, "r", encoding="utf-8") as f:
        rows = list(csv.DictReader(f, delimiter="\t"))

    total = len(rows)
    t_start = time.monotonic()
    progress_log = out_dir / f"{args.prefix}_progress.log"

    results_by_idx: list[dict[str, object] | None] = [None] * total
    completed = 0
    counts = collections.Counter()

    with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as ex:
        fut_to_idx = {
            ex.submit(
                run_one,
                r,
                args.eprover,
                prob_root,
                args.timeout,
                args.mem_mb,
                args.as_mb,
            ): i
            for i, r in enumerate(rows)
        }
        for fut in concurrent.futures.as_completed(fut_to_idx):
            idx = fut_to_idx[fut]
            res = fut.result()
            results_by_idx[idx] = res
            completed += 1
            counts[res["status_class"]] += 1
            if completed % 250 == 0 or completed == total:
                elapsed_s = time.monotonic() - t_start
                with progress_log.open("a", encoding="utf-8") as pf:
                    pf.write(
                        f"{completed}/{total} ({elapsed_s:.1f}s): "
                        f"unsat={counts['unsatisfiable']} sat={counts['satisfiable']} "
                        f"no_decision={counts['no_decision']}\n"
                    )

    wall_s = time.monotonic() - t_start

    # Write full results TSV
    fieldnames = [
        "test_id",
        "tier",
        "ontologyId",
        "question",
        "test_type",
        "evidenceStatus",
        "p_relpath",
        "fmt",
        "status_class",
        "szs_status",
        "reason",
        "rc",
        "elapsed_ms",
        "detail",
    ]
    all_tsv = out_dir / f"{args.prefix}_results.tsv"
    nodec_tsv = out_dir / f"{args.prefix}_nodecision.tsv"
    disagree_ids: list[str] = []
    disagree_blocks: list[str] = []
    other_blocks: list[str] = []

    by_class = collections.Counter()
    by_fmt_class = collections.Counter()
    by_szs = collections.Counter()
    total_cpu_ms = 0
    max_ms = 0

    with (
        all_tsv.open("w", encoding="utf-8", newline="\n") as fa,
        nodec_tsv.open("w", encoding="utf-8", newline="\n") as fn,
    ):
        wa = csv.DictWriter(fa, fieldnames=fieldnames, delimiter="\t", lineterminator="\n")
        wn = csv.DictWriter(fn, fieldnames=fieldnames, delimiter="\t", lineterminator="\n")
        wa.writeheader()
        wn.writeheader()

        for res in results_by_idx:
            assert res is not None
            r = res["row"]
            sc = str(res["status_class"])
            szs = str(res["szs_status"])
            ms = int(res["elapsed_ms"])
            total_cpu_ms += ms
            if ms > max_ms:
                max_ms = ms
            by_class[sc] += 1
            by_fmt_class[(r["fmt"], sc)] += 1
            by_szs[(sc, szs, int(res["rc"]))] += 1

            out_row = {
                "test_id": r["test_id"],
                "tier": r["tier"],
                "ontologyId": r["ontologyId"],
                "question": r["question"],
                "test_type": r["test_type"],
                "evidenceStatus": r["evidenceStatus"],
                "p_relpath": r["p_relpath"],
                "fmt": r["fmt"],
                "status_class": sc,
                "szs_status": szs,
                "reason": res["reason"],
                "rc": res["rc"],
                "elapsed_ms": ms,
                "detail": res["detail"],
            }
            wa.writerow(out_row)

            is_disagree = (args.expected == "unsat" and sc == "satisfiable") or (
                args.expected == "not_unsat" and sc == "unsatisfiable"
            )
            if is_disagree:
                disagree_ids.append(r["test_id"])
                disagree_blocks.append(
                    f"=== DISAGREEMENT: {r['test_id']} ({r['p_relpath']}, fmt={r['fmt']}, "
                    f"expected={args.expected}, status={sc}, szs={szs}, rc={res['rc']}, ms={ms}) ===\n"
                    f"{res['output']}\n"
                )
            if sc == "no_decision":
                wn.writerow(out_row)
                if szs != "ResourceOut" or len(other_blocks) < 20:
                    other_blocks.append(
                        f"=== NO_DECISION: {r['test_id']} ({r['p_relpath']}, fmt={r['fmt']}, "
                        f"szs={szs}, rc={res['rc']}, ms={ms}) ===\n"
                        f"{str(res['output'])[:4000]}\n"
                    )

    (out_dir / f"{args.prefix}_disagreements.ids").write_text(
        "".join(tid + "\n" for tid in disagree_ids), encoding="utf-8"
    )
    (out_dir / f"{args.prefix}_disagreements.txt").write_text(
        "\n".join(disagree_blocks), encoding="utf-8"
    )
    (out_dir / f"{args.prefix}_nodecision_outputs.txt").write_text(
        "\n".join(other_blocks), encoding="utf-8"
    )

    summary_lines = [
        f"Batch: {args.prefix}",
        f"Total problems: {total}",
        f"Timeout per problem: {args.timeout} s, memory cap: {args.mem_mb} MB (prlimit --as={args.as_mb} MB), workers: {args.workers}",
        f"Wall time: {wall_s:.2f} s, Sum of elapsed_ms: {total_cpu_ms} ms ({total_cpu_ms / 1000.0:.2f} s), Max elapsed_ms: {max_ms} ms",
        "",
        "Counts by status_class:",
        f"  unsatisfiable: {by_class['unsatisfiable']}",
        f"  satisfiable:   {by_class['satisfiable']}",
        f"  no_decision:   {by_class['no_decision']}",
        f"  disagreements: {len(disagree_ids)}",
        "",
        "Counts by (fmt, status_class):",
    ]
    for (fmt, sc), cnt in sorted(by_fmt_class.items()):
        summary_lines.append(f"  {fmt}\t{sc}\t{cnt}")
    summary_lines.append("")
    summary_lines.append("Counts by (status_class, szs_status, rc):")
    for (sc, szs, rc), cnt in sorted(by_szs.items()):
        summary_lines.append(f"  {sc}\t{szs}\trc={rc}\t{cnt}")

    (out_dir / f"{args.prefix}_summary.txt").write_text(
        "\n".join(summary_lines) + "\n", encoding="utf-8"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
