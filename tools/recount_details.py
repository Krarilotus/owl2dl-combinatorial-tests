#!/usr/bin/env python3
"""Recounts the measured details of the paper's section "Reasoners on the Quick Core" that the paper leaves to the release
(per-test-results/DETAILS.md) and the Konclude counts of per-test-results/PROTOCOL-first-run.md.

Usage: python3 -I tools/recount_details.py        (from the repository root)
Reads only manifests/gold-*.ofn and per-test-results/. Prints each detail beside the value DETAILS.md gives, with
MATCH or DIFFER, and ALL MATCH at the end. Exit 0 only when every detail matches.
"""

import collections
import csv
import gzip
import re
import sys
import tarfile

ok = True


def check(label, got, want):
    global ok
    same = got == want
    ok &= same
    print(f"{label:72s} {str(got):34s} {'MATCH' if same else 'DIFFER (DETAILS.md: ' + str(want) + ')'}")


def rows(path):
    with gzip.open(path, "rt", encoding="utf-8", newline="") as f:
        return {r["test_id"]: r for r in csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE)}


def key_tests():
    """Tests whose premise has a key axiom, per tier, from the manifests' premise literals."""
    keys = {}
    for tier, m in (("counterexample", "counterexample"), ("coverage", "coverage")):
        with open(f"manifests/gold-{m}.ofn", encoding="utf-8") as f:
            for line in f:
                g = re.match(r"\s*DataPropertyAssertion\(test:fsPremiseOntology :(\S+) ", line)
                if g:
                    keys[g.group(1)] = (tier, "HasKey(" in line)
    return {t for t, (_, k) in keys.items() if k}, keys


def outcome(r):
    return {"pass": "match", "fail": "differ", "timeout": "time-out"}.get(r["verdict"], r["verdict"])


def pair(a, b):
    """A minimal/coverage pair, as each check's label says (the paper's tables give coverage first), e.g. 2,776/15,447."""
    return f"{a:,}/{b:,}"


K = "per-test-results/konclude-"
ANSWERS = {"true", "false", "consistent", "inconsistent"}


def scored(state, run=""):
    """The rows as the outcomes table scores them: Konclude 0.7.0's rescored file (tools/rescore_konclude.py), else as run."""
    return rows(K + state + "/" + run + ("results-rescored.tsv.gz" if state == "0.7.0" else "results.tsv.gz"))


def under_rule(log):
    """Calls that answered only because the adapter as run exempted "'<step>' processing step failed." lines."""
    return {t for t, r in log.items() if r["outcome"] in ANSWERS and int(r["error_lines"]) > 0}


def main():
    keyed, tiers = key_tests()
    n_min = sum(1 for t in keyed if tiers[t][0] == "counterexample")
    check("Konclude: tests with a key in the premise, minimal/coverage", pair(n_min, len(keyed) - n_min), "2,776/15,447")

    for state, want in (("0.7.0", {"match": 17687, "differ": 245, "unsupported": 2, "time-out": 97, "error": 192}),
                        ("189a00b1", {"unsupported": 18139, "error": 54, "time-out": 30})):
        res = scored(state)
        got = collections.Counter(outcome(res[t]) for t in keyed)
        check(f"Konclude {state}: outcomes of the key tests", dict(sorted(got.items())), dict(sorted(want.items())))
    asrun = rows(K + "0.7.0/results.tsv.gz")
    check("Konclude 0.7.0 as run: differences among the key tests (the earlier reading)",
          sum(outcome(asrun[t]) == "differ" for t in keyed), 265)

    for state in ("0.7.0",):
        n = 0
        for run in ("", "repeat/"):
            for r in rows(K + state + "/" + run + "adapter-log.tsv.gz").values():
                n += bool(re.search(r"(?i)key", r["reason"] + " " + r["non_info_lines"]))
        check(f"Konclude {state}: logged lines mentioning keys, both whole runs", n, 0)

    for state, want in (("0.7.0", {"-11": 1218, "-9": 4, "step failed": 2929}), ("189a00b1", {"-11": 122, "-9": 13})):
        log = rows(K + state + "/adapter-log.tsv.gz")
        res = scored(state)
        rule = under_rule(log)
        got = collections.Counter("step failed" if t in rule else log[t]["rc"]
                                  for t, r in res.items() if r["verdict"] == "error")
        check(f"Konclude {state}: errors by cause (step-failed lines, rc -11 SIGSEGV, -9 SIGKILL)",
              dict(sorted(got.items())), dict(sorted(want.items())))

    for state, want in (("0.7.0", ("2,879/50", {"differ": 2925, "match": 4})), ("189a00b1", ("0/0", {}))):
        log = rows(K + state + "/adapter-log.tsv.gz")
        res = rows(K + state + "/results.tsv.gz")
        rule = under_rule(log)
        by_tier = collections.Counter(res[t]["tier"] for t in rule)
        check(f"Konclude {state}: calls under the rule, minimal/coverage / as the run scored them",
              (pair(by_tier["counterexample"], by_tier["coverage"]),
               dict(sorted(collections.Counter(outcome(res[t]) for t in rule).items()))), want)
        if state == "0.7.0":
            new = scored(state)
            same_else = all(new[t] == r for t, r in res.items() if t not in rule)
            check("Konclude 0.7.0: rescored file = as run, those calls Error, every other row unchanged",
                  (sorted({(new[t]["verdict"], new[t]["reasoner_answer"]) for t in rule}), same_else),
                  ([("error", "error")], True))

    for state, want in (("0.7.0", 2930), ("189a00b1", 0)):
        check(f"Konclude {state}: raw run, calls under the rule",
              len(under_rule(rows(K + state + "/raw-run/adapter-log.tsv.gz"))), want)

    for state, want in (("0.7.0", (44637, 5622, {"not match": 5622})),
                        ("189a00b1", (44617, 19067, {"listed": 10, "not match": 19057}))):
        a = scored(state)
        b = scored(state, "raw-run/")
        same = sum(1 for t in a if (a[t]["verdict"], a[t]["reasoner_answer"]) == (b[t]["verdict"], b[t]["reasoner_answer"]))
        idx = rows(K + state + "/raw-run/raw-index.tsv.gz")
        check(f"Konclude {state}: raw run, outcomes as the row's run / kept outputs / why kept",
              (same, len(idx), dict(sorted(collections.Counter(r["why_kept"] for r in idx.values()).items()))), want)

    for state, want in (("0.7.0", (46, 25, 1)), ("189a00b1", (52, 41, 0))):
        a = scored(state)
        b = scored(state, "repeat/")
        changed = [t for t in a if (a[t]["verdict"], a[t]["reasoner_answer"]) != (b[t]["verdict"], b[t]["reasoner_answer"])]
        flips = sum(1 for t in changed if {a[t]["verdict"], b[t]["verdict"]} == {"pass", "fail"})
        check(f"Konclude {state}: repeat run, tests changed / ontologies / match<->differ",
              (len(changed), len({a[t]["ontology_id"] for t in changed}), flips), want)

    for state, banner in (("0.7.0", "Version v0.7.0-1138 - 500e11d9 (Jun 19 2021)"),
                          ("189a00b1", "Version v0.7.0-1139 - 867b65da (Dec 15 2026)")):
        banners, units = collections.Counter(), collections.Counter()
        with tarfile.open(K + state + "/raw-run/raw-nonmatch.tar.gz", "r:gz") as t:
            for m in t:
                if m.isfile() and m.name.endswith(".txt"):
                    text = t.extractfile(m).read().decode("utf-8", "replace")
                    banners.update(re.findall(r"Version v[^\n]*\)", text))
                    units.update(re.findall(r"initialized with (\d+) processing unit", text))
        check(f"Konclude {state}: build banners in the raw run's outputs", sorted(banners), [banner])
        check(f"Konclude {state}: processing units reported in the raw run's outputs", sorted(units), ["1"])

    op = rows("per-test-results/openllet/results.tsv.gz")
    diff = [r for r in op.values() if r["tier"] == "counterexample" and r["verdict"] == "fail"]
    in_o13 = sum(1 for r in diff if set(r["class_label"].split(",")) & {"O1", "O2", "O3"})
    per_ont = collections.Counter(r["ontology_id"] for r in diff)
    check("Openllet: minimal differences in groups O1-O3 / all", f"{in_o13:,}/{len(diff):,}", "8,656/10,724")
    check("Openllet: most minimal differences on one ontology", max(per_ont.values()), 11)

    rd = rows("per-test-results/rustdl/results.tsv.gz")
    wedge = [r for r in rd.values() if "consistency wedge" in r["detail"]]
    by_tier = collections.Counter(r["tier"] for r in wedge)
    check("rustdl: answers decided on the consistency wedge alone, minimal/coverage",
          pair(by_tier["counterexample"], by_tier["coverage"]), "471/390")
    check("rustdl: verdicts of those answers", sorted({r["verdict"] for r in wedge}), ["pass"])
    warned = sum(1 for r in rd.values() if r["verdict"] in ("pass", "fail") and r["detail"])
    check("rustdl: warned answers that are not wedge matches", warned - len(wedge), 0)

    # Openllet's warnings: the answers that carry one, by tier and outcome, and what the warnings say
    op = rows("per-test-results/openllet/results.tsv.gz")
    w = [r for r in op.values() if r["verdict"] in ("pass", "fail") and r["detail"]]
    by = collections.Counter((r["tier"], r["verdict"]) for r in w)
    check("Openllet warned: coverage (match+differ) / minimal (match+differ)",
          (by[("coverage", "pass")] + by[("coverage", "fail")], by[("coverage", "pass")], by[("coverage", "fail")],
           by[("counterexample", "pass")] + by[("counterexample", "fail")], by[("counterexample", "pass")],
           by[("counterexample", "fail")]), (1326, 1324, 2, 75, 1, 74))
    check("Openllet warned: matches / differences / all", (by[("coverage", "pass")] + by[("counterexample", "pass")],
          by[("coverage", "fail")] + by[("counterexample", "fail")], len(w)), (1325, 76, 1401))
    first = collections.Counter()
    for r in w:
        d = r["detail"]
        first["transitivity" if "ignoreTransitivity Unsupported axiom: Ignoring transitivity and/or complex subproperty" in d.split("WARNING", 2)[1]
              else "clash BOTTOM_PROP" if "Unexpected asserted _clash type: [Clash" in d.split("WARNING", 2)[1] and "BOTTOM_PROP" in d.split("WARNING", 2)[1]
              else "chain cycle" if "Cycle detected in the complex subproperty chain" in d.split("WARNING", 2)[1]
              else "other"] += 1
    check("Openllet warned: first warning ignores transitivity / asserted bottom-property clash / chain cycle / other",
          (first["transitivity"], first["clash BOTTOM_PROP"], first["chain cycle"], first["other"]), (1023, 247, 130, 1))

    # The Java systems' errors: each an exception the reasoner raised in its fresh process
    for s, want in (("hermit", (5, 5)), ("jfact", (45, 10)), ("openllet", (193, 46))):
        err = [r for r in rows(f"per-test-results/{s}/results.tsv.gz").values() if r["verdict"] == "error"]
        check(f"{s}: errors / their ontologies", (len(err), len({r['ontology_id'] for r in err})), want)
    he = [r for r in rows("per-test-results/hermit/results.tsv.gz").values() if r["verdict"] == "error"]
    check("HermiT: errors that are NullPointerException 'operands cannot be null or empty' / on inconsistency tests",
          (sum("java.lang.NullPointerException: operands cannot be null or empty" in r["detail"] for r in he),
           sum(r["expected"] == "inconsistent" for r in he)), (5, 5))
    jf = [r for r in rows("per-test-results/jfact/results.tsv.gz").values() if r["verdict"] == "error"]
    check("JFact: errors that are ConcurrentModificationException", sum("java.util.ConcurrentModificationException" in r["detail"] for r in jf), 45)
    oe = [r for r in op.values() if r["verdict"] == "error"]
    kinds = collections.Counter(
        "nominal not found" if "is not found in the KB" in r["detail"]
        else "nominal (other message)" if "InternalReasonerException: Nominal" in r["detail"]
        else "ConcurrentModificationException" if "java.util.ConcurrentModificationException" in r["detail"]
        else "pruned node" if "Adding edge to a pruned _node" in r["detail"]
        else "warning, then no answer" for r in oe)
    check("Openllet errors: nominal not found in the KB / other nominal / CME / pruned node / warning then no answer",
          (kinds["nominal not found"], kinds["nominal (other message)"], kinds["ConcurrentModificationException"],
           kinds["pruned node"], kinds["warning, then no answer"]), (115, 2, 55, 6, 15))

    print("ALL MATCH" if ok else "SOMETHING DIFFERS")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
