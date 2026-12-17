"""List every construct that keeps a W3C case outside the translator's reach (not only the first stop).

Usage: reasons.py W3C_CHECK_DIR
For each case with a row not taken (data/reach.tsv), each axiom of its premise, conclusion and non-conclusion is
tried alone: through the translator (on a one-axiom document) and through the fragment gate. Writes
reasons.tsv: key, identifier, rows taken/rows, every distinct reason with the role it occurs in.
"""
import os
import sys
from collections import OrderedDict

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import w3clib as W  # noqa: E402
import classify as C  # noqa: E402

T = W.T


def axiom_reasons(ax, role, defined):
    out = []
    if role != "premise" and W.has_anon([ax]):
        out.append("anonymous individual")
    try:
        W.gate(None, {p + ":": b for p, b in W.STD.items()}, [ax], {}, anon_ok=True)
        for dt in W.datatypes_used(ax):
            if dt not in W.BUILTIN_DT and dt not in defined:
                raise W.OutOfReach("datatype " + dt)
    except W.OutOfReach as e:
        out.append(e.args[0])
    try:
        T.translate(W.doc([ax]), "consistency")
    except Exception as e:  # noqa: BLE001 - every stop is a reason to list
        out.append(C.reason_of(e))
    if role != "premise" and ax.head != "Declaration":
        try:
            W.negations(ax, W.Fresh())
        except W.OutOfReach as e:
            out.append(e.args[0])
    return out


def main(root):
    with open(os.path.join(root, "data", "reach.tsv"), encoding="utf-8") as f:
        f.readline()
        rows = [l.rstrip("\n").split("\t") for l in f if l.strip()]
    with open(os.path.join(root, "data", "cases.tsv"), encoding="utf-8") as f:
        f.readline()
        ident = {l.split("\t")[0]: l.split("\t")[1] for l in f if l.strip()}
    by = OrderedDict()
    for r in rows:
        by.setdefault(r[0], []).append(r)
    out = []
    for key, rs in by.items():
        if all(r[2] == "in" for r in rs):
            continue
        cdir = os.path.join(root, "data", "cases", key)
        reasons = OrderedDict()
        for r in rs:
            if r[2] == "out" and ("imports" in r[3] or "no logical axiom" in r[3]):
                reasons[r[3]] = None
        for role in ("premise", "conclusion", "nonconclusion"):
            ax, how = C.load(cdir, role)
            if ax is None:
                continue
            defined = {T.norm_entity(a.args[0]) for a in ax if a.head == "DatatypeDefinition"}
            for a in ax:
                for why in axiom_reasons(a, role, defined):
                    reasons[f"{why} ({role})"] = None
        taken = sum(1 for r in rs if r[2] == "in")
        out.append((key, ident[key], f"{taken}/{len(rs)}", "; ".join(reasons)))
    with open(os.path.join(root, "reasons.tsv"), "w", encoding="utf-8", newline="\n") as f:
        f.write("key\tidentifier\trows_taken\treasons\n")
        for x in out:
            f.write("\t".join(x) + "\n")
    print("cases listed", len(out), "none taken", sum(1 for x in out if x[2].startswith("0/")))


if __name__ == "__main__":
    main(sys.argv[1])
