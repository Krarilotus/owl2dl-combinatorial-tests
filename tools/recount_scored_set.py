#!/usr/bin/env python3
"""Recounts the paper's scored set: the scored tests by tier and type (manifests, against summary.tsv), and the
breakdown of the 286 unscored questions in manifests/observations.ofn: the paper's section "Format and Scored Set", and the
Closed and Undecided columns of its table of prover outcomes.

Usage: python3 -I tools/recount_scored_set.py        (from the repository root; reads manifests/, evidence/,
summary.tsv and per-test-results/)

An ontology's eleven questions are its consistency question and ten entailment questions. A question is scored
(the scored manifests, gold-*.ofn) only with a printed proof or a printed finite model (evidence/<tier>/<ontology>/<question>.out).
The breakdown:
- closed: a consistency question without a printed model whose ontology contributes ten scored non-entailment tests;
  their printed countermodels show the ontology consistent. Checked here: each of the ten has its evidence file
  with SZS status Satisfiable and a complete FiniteModel block, and no evidence file holds a model or proof for the
  consistency question itself.
- unasked: the ten entailment questions of an ontology without any scored test, which were not put to the prover
  because its consistency was not settled. Their ontologies are the nine whose consistency is undecided and c2413,
  whose proof of inconsistency was set aside (README; the paper's section "Format and Scored Set"). For these ten
  ontologies no evidence file exists.
- undecided: the consistency questions of those nine, and the entailment questions without an evidence file on an
  ontology whose other questions are scored.
Then the set-aside ontology c2413 under the protocol of the per-test results: NRESE 1.5.0's and HermiT's runs over
observations.ofn (per-test-results/<system>/observations/), their answers on c2413 and NRESE's time per call, against
NRESE's slowest scored test (per-test-results/nrese/results.tsv.gz).
Prints each count beside the paper's; ALL MATCH at the end.
"""

import collections
import csv
import gzip
import os
import re
import sys

A = re.compile(r'\s*(?:Data|Object)PropertyAssertion\((suite|test):(\w+) :(\S+) "?([^"]*)"?(?:\^\^xsd:string)?\)\s*$')
KEEP = {"tier", "ontologyId", "question", "evidencePath", "observedAnswer", "status", "evidenceStatus"}
SET_ASIDE = "c2413"
TIER = {"coverage": "coverage", "counterexample": "minimal"}


def records(path):
    rows = collections.defaultdict(dict)
    for line in open(path, encoding="utf-8"):
        m = A.match(line)
        if m and m.group(2) in KEEP:
            rows[m.group(3)][m.group(2)] = m.group(4)
    return rows


def evidence(path):
    """'model', 'proof' or the reason it is neither."""
    if not os.path.exists(path):
        return "missing"
    text = open(path, encoding="utf-8", errors="replace").read()
    if "SZS status Satisfiable" in text and "SZS output start FiniteModel" in text and "SZS output end FiniteModel" in text:
        return "model"
    if "SZS status Unsatisfiable" in text and "SZS output start Proof" in text and "SZS output end Proof" in text:
        return "proof"
    return "neither"


def main():
    obs = records("manifests/observations.ofn")
    gold = {}
    for name in ("gold-coverage.ofn", "gold-counterexample.ofn"):
        gold.update(records(f"manifests/{name}"))
    gold_by_ont = collections.defaultdict(list)
    for t, r in gold.items():
        gold_by_ont[(r["tier"], r["ontologyId"])].append(r)
    obs_by_ont = collections.defaultdict(list)
    for t, r in obs.items():
        obs_by_ont[(r["tier"], r["ontologyId"])].append(r)

    closed, unasked, undecided, set_aside, models, odd = [], [], [], [], 0, []
    for key, rs in sorted(obs_by_ont.items()):
        tier, oid = key
        cons = [r for r in rs if r["question"] == "consistent"]
        ent = [r for r in rs if r["question"] != "consistent"]
        scored = gold_by_ont.get(key, [])
        if cons and scored:
            # closed: ten scored non-entailment tests with a model each, nothing for the consistency question
            ev = [evidence(g["evidencePath"]) for g in scored]
            ok = (len(scored) == 10 and all(e == "model" for e in ev)
                  and all(g["question"] != "consistent" for g in scored)
                  and evidence(f"evidence/{tier}/{oid}/consistent.out") in ("missing", "neither") and not ent)
            models += ev.count("model")
            (closed if ok else odd).append((key, "closed?"))
        elif cons and not scored:
            ok = len(ent) == 10 and not os.path.isdir(f"evidence/{tier}/{oid}")
            if not ok:
                odd.append((key, "unasked?"))
            unasked += [(key, r["question"]) for r in ent]
            if oid == SET_ASIDE:
                set_aside.append(key)
            else:
                undecided.append((key, "consistent"))
        elif ent and scored:
            for r in ent:
                path = f"evidence/{tier}/{oid}/{r['question']}.out"
                if evidence(path) == "missing" and len(scored) + len(ent) == 11:
                    undecided.append((key, r["question"]))
                else:
                    odd.append((key, r["question"]))
        else:
            odd.extend((key, r["question"]) for r in rs)

    def split(items):
        c = collections.Counter(TIER[k[0]] for k, _ in items)
        return c["coverage"], c["minimal"]

    ok = True

    def show(what, got, want):
        nonlocal ok
        same = got == want
        ok &= same
        print(f"{what:74s} {str(got):18s} {'MATCH' if same else f'DIFFER (paper: {want})'}")

    # the scored tests by tier and type (manifests), against summary.tsv and the paper's totals
    kind = collections.Counter()
    for name, rs in (("gold-coverage.ofn", "coverage"), ("gold-counterexample.ofn", "minimal")):
        for line in open(f"manifests/{name}", encoding="utf-8"):
            m = re.match(r"\s*ClassAssertion\(test:(\w+Test) :(\S+)\)\s*$", line)
            if m:
                kind[(rs, m.group(1))] += 1
    types = ("ConsistencyTest", "InconsistencyTest", "PositiveEntailmentTest", "NegativeEntailmentTest")
    summary = {}
    for line in open("summary.tsv", encoding="utf-8"):
        f = line.rstrip("\n").split("\t")
        if f[0] == "test_type" and f[2] == "gold":
            summary[(TIER[f[1]], f[3])] = int(f[4])
    for t in ("coverage", "minimal"):
        show(f"scored {t} tests: consistency / inconsistency / entailment / non-entailment",
             tuple(kind[(t, k)] for k in types), {"coverage": (2459, 890, 515, 24091), "minimal": (1270, 1044, 2322, 12078)}[t])
        show(f"  the same in summary.tsv", tuple(summary[(t, k)] for k in types), tuple(kind[(t, k)] for k in types))
    tot = {k: kind[("coverage", k)] + kind[("minimal", k)] for k in types}
    show("scored tests in all / coverage / minimal",
         (sum(tot.values()), sum(kind[("coverage", k)] for k in types), sum(kind[("minimal", k)] for k in types)), (44669, 27955, 16714))
    show("model-backed: consistency + non-entailment = all", (tot[types[0]], tot[types[3]], tot[types[0]] + tot[types[3]]), (3729, 36169, 39898))
    show("proof-backed: inconsistency + entailment = all", (tot[types[1]], tot[types[2]], tot[types[1]] + tot[types[2]]), (1934, 2837, 4771))
    ev = collections.Counter(r.get("evidenceStatus") for r in gold.values())
    show("  evidence status of the scored tests: model-found / proved", (ev["model-found"], ev["proved"]), (39898, 4771))

    by_tier = collections.Counter(TIER[r["tier"]] for r in obs.values())
    show("unscored questions in observations.ofn (coverage, minimal)", (len(obs), by_tier["coverage"], by_tier["minimal"]), (286, 39, 247))
    show("of them consistency / entailment questions",
         (sum(r["question"] == "consistent" for r in obs.values()), sum(r["question"] != "consistent" for r in obs.values())), (182, 104))
    show("closed consistency questions (coverage, minimal)", (len(closed),) + split(closed), (172, 2, 170))
    show("checked countermodels of their ontologies' ten non-entailment tests", models, 1720)
    show("undecided questions (coverage, minimal)", (len(undecided),) + split(undecided), (13, 6, 7))
    show("  of them consistency questions / entailment questions",
         (sum(q == "consistent" for _, q in undecided), sum(q != "consistent" for _, q in undecided)), (9, 4))
    show("question whose proof was set aside (c2413's consistency question)", len(set_aside), 1)
    onts = {k for k, _ in unasked}
    show("unasked entailment questions / their ontologies", (len(unasked), len(onts)), (100, 10))
    show("  ontologies: consistency undecided / c2413",
         (len(onts - set(set_aside)), len(onts & set(set_aside))), (9, 1))
    show("closed + undecided + set aside + unasked = all", len(closed) + len(undecided) + len(set_aside) + len(unasked), 286)
    c = obs.get(f"cov-{SET_ASIDE}-consistent", {})
    show("c2413 in observations.ofn: its archived answers", c.get("observedAnswer"), "hermit=inconsistent openllet=inconsistent ours=t")
    show("questions fitting none of the above", len(odd), 0)
    if odd:
        print("  e.g.", odd[:5])

    # c2413 under the protocol of the per-test results (per-test-results/RUNS.md, "The unscored observations")
    def rows(path):
        with gzip.open(path, "rt", encoding="utf-8") as f:
            return list(csv.DictReader(f, delimiter="\t"))

    nrese = rows("per-test-results/nrese/observations/results.tsv.gz")
    hermit = rows("per-test-results/hermit/observations/results.tsv.gz")
    show("NRESE 1.5.0 / HermiT on observations.ofn: tests in the run", (len(nrese), len(hermit)), (286, 286))
    same = {r["test_id"]: r["reasoner_answer"] for r in nrese} == {r["test_id"]: r["reasoner_answer"] for r in hermit}
    show("  the two give the same answer on every test", same, True)
    n13 = [r for r in nrese if r["ontology_id"] == SET_ASIDE]
    h13 = [r for r in hermit if r["ontology_id"] == SET_ASIDE]
    show("c2413: NRESE 1.5.0 calls / all answered inconsistent", (len(n13), all(r["reasoner_answer"] == "inconsistent" for r in n13)), (11, True))
    show("c2413: HermiT calls / all answered inconsistent", (len(h13), all(r["reasoner_answer"] == "inconsistent" for r in h13)), (11, True))
    ms = sorted(int(r["ms"]) for r in n13)
    show("c2413: NRESE's time per call, min..max in ms (about 15 s)", (ms[0], ms[-1]), (14692, 15544))
    ms = sorted(int(r["ms"]) for r in h13)
    show("c2413: HermiT's time per call, min..max in ms", (ms[0], ms[-1]), (2696, 5903))
    scored = max(int(r["ms"]) for r in rows("per-test-results/nrese/results.tsv.gz"))
    show("NRESE 1.5.0's slowest scored test in ms (far below c2413's calls)", scored, 166)
    others = max(int(r["ms"]) for r in nrese if r["ontology_id"] != SET_ASIDE)
    show("NRESE 1.5.0's slowest other unscored question in ms", others < 1000, True)
    print("ALL MATCH" if ok else "SOMETHING DIFFERS")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
