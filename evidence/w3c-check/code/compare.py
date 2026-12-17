"""Check every printed model with the suite's evaluator and compare the prover's verdicts with the W3C's.

Usage: compare.py W3C_CHECK_DIR SOLVE_DIR
Reads data/reach.tsv, problems/, SOLVE_DIR/results.tsv and SOLVE_DIR/runs/; writes compare.tsv (one row per test
row taken) and models.tsv (one row per printed model) in W3C_CHECK_DIR, and prints the counts.

Per row: Consistency expects the premise problem consistent, Inconsistency expects it inconsistent.
PositiveEntailment (entailed) expects every negation problem inconsistent; NegativeEntailment (not entailed)
expects at least one consistent. The prover's answer for the row:
  entailed / inconsistent   every problem has a proof
  not entailed / consistent some problem has a model (for entailment rows the model is checked against the W3C's own
                            conclusion text as a non-conclusion, not against our negation)
  no answer                 otherwise
A model counts as checked only when the evaluator confirms it; "unchecked" when the evaluator cannot read the case
(names outside the suite's vocabulary); "refuted" is reported as a fault of the translation or the evaluator.
"""
import os
import sys

sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "..", "..", "src", "evaluator"))  # the repository's, as released
import model_evaluator as E  # noqa: E402

SHORT = {"ConsistencyTest": "cons", "InconsistencyTest": "incons",
         "PositiveEntailmentTest": "pos", "NegativeEntailmentTest": "neg"}
W3C = {"ConsistencyTest": "consistent", "InconsistencyTest": "inconsistent",
       "PositiveEntailmentTest": "entailed", "NegativeEntailmentTest": "not entailed"}


def read_tsv(path):
    with open(path, encoding="utf-8") as f:
        head = f.readline().rstrip("\n").split("\t")
        return [dict(zip(head, l.rstrip("\n").split("\t"))) for l in f if l.strip()]


def check_model(root, solve, key, ttype, stem, ev):
    pdir = os.path.join(root, "problems", key)
    prem = os.path.join(pdir, f"eval-{SHORT[ttype]}-premise.ofn")
    out = os.path.join(solve, "runs", key, stem + (".fmb2.out" if ev == "model2" else ".fmb.out"))
    if not os.path.exists(prem):
        return "unchecked", "names outside the suite's vocabulary"
    with open(out, encoding="utf-8") as f:
        model = f.read()
    with open(prem, encoding="utf-8") as f:
        prem_text = f.read()
    if ttype in ("ConsistencyTest", "InconsistencyTest"):
        r = E.evaluate_test("ConsistencyTest", prem_text, model)
    else:
        with open(os.path.join(pdir, f"eval-{SHORT[ttype]}-conclusion.ofn"), encoding="utf-8") as f:
            r = E.evaluate_test("NegativeEntailmentTest", prem_text, model, f.read())
    return r.verdict, r.reason


def main(root, solve):
    reach = [r for r in read_tsv(os.path.join(root, "data", "reach.tsv")) if r["reach"] == "in"]
    res = {(r["key"], r["problem"]): r for r in read_tsv(os.path.join(solve, "results.tsv"))}
    rows, mrows = [], []
    for r in reach:
        key, ttype, n = r["key"], r["test_type"], int(r["problems"])
        stems = [f"{SHORT[ttype]}-{i}" for i in range(1, n + 1)]
        verdicts = []
        for s in stems:
            x = res[(key, s)]
            v, ev = x["verdict"], x["evidence"]
            chk = ""
            if v == "consistent":
                chk, why = check_model(root, solve, key, ttype, s, ev)
                mrows.append((key, ttype, s, chk, why))
            verdicts.append((s, v, ev, chk))
        if any(v == "conflict" for _, v, _, _ in verdicts):
            ans, basis = "conflict", "proof and model"
        elif any(v == "consistent" for _, v, _, _ in verdicts):
            ans = "consistent" if ttype in ("ConsistencyTest", "InconsistencyTest") else "not entailed"
            chks = [c for _, v, _, c in verdicts if v == "consistent"]
            basis = "model " + ("confirmed" if "confirmed" in chks else ("refuted" if "refuted" in chks else
                                                                         "unchecked"))
        elif all(v == "inconsistent" for _, v, _, _ in verdicts):
            ans = "inconsistent" if ttype in ("ConsistencyTest", "InconsistencyTest") else "entailed"
            basis = "proof" if len(verdicts) == 1 else f"{len(verdicts)} proofs"
        else:
            ans, basis = "no answer", ",".join(f"{s}:{v}" for s, v, _, _ in verdicts)
        agree = "no answer" if ans == "no answer" else ("agree" if ans == W3C[ttype] else "DISAGREE")
        rows.append((key, ttype, W3C[ttype], ans, basis, agree, r["sources"], r["names"]))
    with open(os.path.join(root, "compare.tsv"), "w", encoding="utf-8", newline="\n") as f:
        f.write("key\ttest_type\tw3c\tprover\tevidence\toutcome\tsources\tnames\n")
        for x in rows:
            f.write("\t".join(x) + "\n")
    with open(os.path.join(root, "models.tsv"), "w", encoding="utf-8", newline="\n") as f:
        f.write("key\ttest_type\tproblem\tevaluator\treason\n")
        for x in mrows:
            f.write("\t".join(x) + "\n")
    from collections import Counter
    print("rows taken", len(rows))
    for (t, o), c in sorted(Counter((x[1], x[5]) for x in rows).items()):
        print(f"  {t:24s} {o:10s} {c}")
    print("evidence of agreeing rows", dict(Counter(x[4] for x in rows if x[5] == "agree")))
    print("models", dict(Counter(x[3] for x in mrows)))
    for x in rows:
        if x[5] != "agree":
            print("  ", "\t".join(x))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
