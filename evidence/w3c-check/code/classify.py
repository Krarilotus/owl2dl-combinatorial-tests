"""Decide, per approved W3C OWL 2 DL case and test type, whether the suite's translator can take it, and write the
problems it can take.

Usage: classify.py W3C_CHECK_DIR
Reads data/cases.tsv and data/cases/<key>/; writes data/reach.tsv (one row per case and test type) and
problems/<key>/<type>-<n>.{ofn,p} plus problems/index.tsv (one row per prover problem).

Per case and type:
  ConsistencyTest / InconsistencyTest: one problem, the premise, question "consistency".
  PositiveEntailmentTest: per conclusion axiom, per negation set (w3clib.negations), one problem; W3C answer
    "entailed" means every problem is inconsistent.
  NegativeEntailmentTest: the same over the non-conclusion; W3C answer "not entailed" means some problem is
    consistent.
Names are renamed bijectively into the suite's vocabulary (:A :B, :r :s, :d, :a :b) when they fit, so that the
suite's evaluator can check printed models; otherwise they stay full IRIs and a model stays unchecked.
"""
from __future__ import annotations

import os
import re
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import w3clib as W  # noqa: E402

T = W.T
TYPES = ["ConsistencyTest", "InconsistencyTest", "PositiveEntailmentTest", "NegativeEntailmentTest"]
SUITE = "http://example.org/scope#"
ANON_OK = True  # premise-side anonymous individuals as Skolem constants; rows say anon=premise


def reason_of(exc) -> str:
    msg = str(exc)
    m = re.search(r"head='(\w+)'", msg)
    if isinstance(exc, T.UnsupportedConstructError):
        if msg.startswith("Unsupported axiom") and m:
            return "axiom " + m.group(1)
        if msg.startswith("Unknown class expr") or msg.startswith("Unknown CE"):
            return "class expression " + (m.group(1) if m else "?")
        if msg.startswith("Unknown data range") or msg.startswith("Unknown DR"):
            return "data range " + (m.group(1) if m else "?")
        if "non-integer datatype" in msg:
            return "facet on a datatype other than xsd:integer"
        if "literal" in msg.lower():
            return "literal outside integers 0 and 1"
        if "facet" in msg.lower() or "Facet" in msg:
            return "facet outside min/maxInclusive 0/1 on xsd:integer"
        return msg.split(":")[0]
    if isinstance(exc, W.OutOfReach):
        return exc.args[0]
    return type(exc).__name__ + ": " + msg[:80]


def kinds(axioms):
    """Entities by kind, from declarations and positions (enough to choose a renaming)."""
    cls, op, dp, ind = set(), set(), set(), set()
    info = T.collect_info(axioms, include_scope_query_vocab=False)
    cls |= info.classes
    op |= info.obj_props
    dp |= info.data_props
    ind |= info.individuals
    return cls, op, dp, ind


def renaming(axioms):
    cls, op, dp, ind = kinds(axioms)
    if len(cls) > 2 or len(op) > 2 or len(dp) > 1 or len(ind) > 2:
        return None
    if cls & op or cls & dp or op & dp or (cls | op | dp) & ind:
        return None  # punning: keep full IRIs
    ren = {}
    for names, targets in ((cls, ["A", "B"]), (op, ["r", "s"]), (dp, ["d"]), (ind, ["a", "b"])):
        for n, t in zip(sorted(names), targets):
            ren[n] = "<" + SUITE + t + ">"
    return ren


def apply(x, ren):
    if isinstance(x, T.Node):
        return T.Node(x.head, [apply(a, ren) for a in x.args])
    if isinstance(x, str) and x in ren:
        return ren[x]
    return x


def load(case_dir, role):
    path, how = W.pick(case_dir, role)
    if path is None:
        return None, how
    forms, pfx, axioms = W.parse(W.read(path))
    return W.conclusion_with_premise_prefixes(axioms, pfx, pfx), how


def problems_for(case_dir, ttype):
    prem, how = load(case_dir, "premise")
    if prem is None:
        raise W.OutOfReach("premise " + how + " (imports)" if how == "unconverted" else "premise " + how)
    sources = {"premise": how}
    std_pfx = {p + ":": b for p, b in W.STD.items()}
    has_key = any(ax.head == "HasKey" for ax in prem)
    if ttype in ("ConsistencyTest", "InconsistencyTest"):
        sets = [[]]
        concl = None
    else:
        role = "conclusion" if ttype == "PositiveEntailmentTest" else "nonconclusion"
        concl, chow = load(case_dir, role)
        if concl is None:
            raise W.OutOfReach(role + " " + chow)
        sources[role] = chow
        fresh = W.Fresh()
        sets = []
        for ax in concl:
            ng = W.negations(ax, fresh)
            if ng is not None:
                sets += ng
        if not sets:
            raise W.OutOfReach("conclusion has no logical axiom")
        if has_key and fresh.k:
            raise W.OutOfReach("key in premise with a fresh witness")
    out = []
    symmap = {}
    all_axioms = prem + [a for s in sets for a in s] + (concl or [])
    anon = W.has_anon(prem)
    if concl is not None and W.has_anon(concl):
        raise W.OutOfReach("anonymous individual in conclusion")
    if anon and has_key:
        raise W.OutOfReach("anonymous individual with a key")
    if anon and not ANON_OK:
        raise W.OutOfReach("anonymous individual")
    W.gate(None, std_pfx, all_axioms, symmap, anon_ok=anon)
    sources["anon"] = "premise" if anon else "none"
    ren = renaming([a for a in prem + (concl or []) if a.head != "Declaration"] +
                   [a for a in prem + (concl or []) if a.head == "Declaration"])
    for s in sets:
        doc_axioms = prem + s
        if ren is not None:
            # witnesses (<urn:w3c-check:witnessN>) are not renamed; the evaluator reads only the suite's names
            doc_axioms = [apply(a, ren) for a in doc_axioms]
        text = W.doc(doc_axioms)
        tptp, fmt = T.translate(text, "consistency")
        out.append((text, tptp, fmt))
    prem_ren = None
    concl_ren = None
    if ren is not None:
        prem_ren = W.doc([apply(a, ren) for a in prem])
        if concl is not None:
            concl_ren = W.doc([apply(a, ren) for a in concl if a.head != "Declaration"])
    return out, sources, prem_ren, concl_ren


def main(root):
    rows = []
    idx = []
    with open(os.path.join(root, "data", "cases.tsv"), encoding="utf-8") as f:
        header = f.readline()
        cases = [l.rstrip("\n").split("\t") for l in f if l.strip()]
    for key, ident, types, sem, files in cases:
        cdir = os.path.join(root, "data", "cases", key)
        for ttype in [t for t in TYPES if t in types.split(",")]:
            try:
                probs, sources, prem_ren, concl_ren = problems_for(cdir, ttype)
            except (T.UnsupportedConstructError, W.OutOfReach, ValueError, AssertionError, IndexError) as e:
                rows.append((key, ttype, "out", reason_of(e), "", "", ""))
                continue
            pdir = os.path.join(root, "problems", key)
            os.makedirs(pdir, exist_ok=True)
            short = {"ConsistencyTest": "cons", "InconsistencyTest": "incons",
                     "PositiveEntailmentTest": "pos", "NegativeEntailmentTest": "neg"}[ttype]
            # the evaluator's inputs: the renamed premise (and conclusion), when the names fit
            if prem_ren is not None:
                with open(os.path.join(pdir, f"eval-{short}-premise.ofn"), "w", encoding="utf-8",
                          newline="\n") as f:
                    f.write(prem_ren)
                if concl_ren is not None:
                    with open(os.path.join(pdir, f"eval-{short}-conclusion.ofn"), "w", encoding="utf-8",
                              newline="\n") as f:
                        f.write(concl_ren)
            for n, (text, tptp, fmt) in enumerate(probs, 1):
                stem = f"{short}-{n}"
                with open(os.path.join(pdir, stem + ".ofn"), "w", encoding="utf-8", newline="\n") as f:
                    f.write(text)
                with open(os.path.join(pdir, stem + ".p"), "w", encoding="utf-8", newline="\n") as f:
                    f.write(tptp)
                idx.append((key, ttype, stem, fmt, "renamed" if prem_ren is not None else "full-iri"))
            rows.append((key, ttype, "in", "", str(len(probs)), ";".join(f"{k}={v}" for k, v in sources.items()),
                         "renamed" if prem_ren is not None else "full-iri"))
    with open(os.path.join(root, "data", "reach.tsv"), "w", encoding="utf-8", newline="\n") as f:
        f.write("key\ttest_type\treach\treason\tproblems\tsources\tnames\n")
        for r in rows:
            f.write("\t".join(r) + "\n")
    os.makedirs(os.path.join(root, "problems"), exist_ok=True)
    with open(os.path.join(root, "problems", "index.tsv"), "w", encoding="utf-8", newline="\n") as f:
        f.write("key\ttest_type\tproblem\tformat\tnames\n")
        for r in idx:
            f.write("\t".join(r) + "\n")
    print("rows", len(rows), "problems", len(idx))


if __name__ == "__main__":
    main(sys.argv[1])
