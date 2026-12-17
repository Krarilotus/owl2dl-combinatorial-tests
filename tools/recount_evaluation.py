#!/usr/bin/env python3
"""Recounts the numbers of the paper's section "Reasoners on the Quick Core" that rest on runs, and the settings
and details the paper leaves to per-test-results/PROTOCOL-first-run.md, RUNS.md and DETAILS.md (RUNS.md lists the runs).

Usage: python3 -I tools/recount_evaluation.py        (from the repository root)
Reads only manifests/, adapters/, src/ and per-test-results/. Each line names where the number stands:
"Reasoners on the Quick Core (<topic>):" for a sentence of the paper's section "Reasoners on the Quick Core", "Outcomes
table:" for its table of outcomes per test, "Runner defaults:" for the runner's defaults, and "PROTOCOL:", "RUNS:" or "DETAILS:" for a number that only
the release's file states. Prints each beside the expected value with MATCH or DIFFER, and ALL MATCH at the end;
exit 0 only when every number matches. The outcomes table's cells are recounted by tools/recount_outcomes.py, further details
by tools/recount_details.py.
"""

import collections
import csv
import gzip
import re
import sys

P = "per-test-results/"
# SHA-256 of v1.0.0's src/runsuite/run_suite.py, the runner of every recorded run here
V100_RUN_SUITE = "c19af05c55fc7fe5e594943a051f118107c703312c9c951d43dd892ed696b531"
ok = True


def check(label, got, want):
    global ok
    same = got == want
    ok &= same
    print(f"{label:78s} {str(got):30s} {'MATCH' if same else 'DIFFER (paper: ' + str(want) + ')'}")


def rows(path):
    with gzip.open(P + path, "rt", encoding="utf-8", newline="") as f:
        return {r["test_id"]: r for r in csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE)}


def selection(path):
    with open(P + path, encoding="utf-8") as f:
        return {tuple(ln.rstrip("\n").split("\t")[:2]): (ln.rstrip("\n").split("\t") + [""])[2]
                for ln in f if ln.strip()}


def onts(rs, pred=lambda r: True):
    return {(r["tier"], r["ontology_id"]) for r in rs.values() if pred(r)}


def changed(row, runs):
    """Tests whose verdict is not the same in the row and in every repeat that asked them."""
    ids = set().union(*runs)
    return {t for t in ids if len({row[t]["verdict"]} | {r[t]["verdict"] for r in runs if t in r}) > 1}


def premises():
    prem = {}
    for m in ("counterexample", "coverage"):
        with open(f"manifests/gold-{m}.ofn", encoding="utf-8") as f:
            for line in f:
                g = re.match(r"\s*DataPropertyAssertion\(test:fsPremiseOntology :(\S+) ", line)
                if g:
                    prem[g.group(1)] = line
    return prem


def sections(path):
    """A setup.txt as {(part, file): text}: each record follows a line '### <part>/<file>'."""
    out, key = {}, None
    for line in open(P + path, encoding="utf-8").read().split("\n"):
        if line.startswith("### "):
            key = tuple(line[4:].split("/", 1))
            out[key] = []
        elif key:
            out[key].append(line)
    return {k: "\n".join(v).strip("\n") for k, v in out.items()}


def sha256(path):
    import hashlib
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def setup_checks():
    """PROTOCOL: from the setup records of the eight rows' runs (<system>/setup.txt, machines/)."""
    calls, jobs = {}, {}
    for s in ("hermit", "openllet", "jfact", "nrese", "rustdl", "km"):
        sec = sections(f"{s}/setup.txt")
        c = [ln for (p, f), t in sec.items() if f.endswith(".cmd.txt") for ln in t.splitlines()]
        c += [" ".join(t.replace("\\\n", " ").split()) for (p, f), t in sec.items() if f.startswith("job script")]
        calls[s] = [x for x in c if "run_suite.py" in x]
        jobs[s] = sorted({re.search(r"--jobs (\d+)", x).group(1) for x in calls[s]})
        if s in ("rustdl", "km"):  # the runner's call is in the job script, once for all its parts
            assert len(calls[s]) == 1, s
    check("Reasoners on the Quick Core (protocol): every runner call of the six rows: --cmd, --timeout 20, --mem-mb 0",
          all("--cmd " in x and "--timeout 20 " in x and "--mem-mb 0 " in x for c in calls.values() for x in c), True)
    check("PROTOCOL: questions at a time (--jobs): Java systems and NRESE / rustdl / KM",
          (jobs["hermit"], jobs["openllet"], jobs["jfact"], jobs["nrese"], jobs["rustdl"], jobs["km"]),
          (["8"], ["8"], ["8"], ["8"], ["4"], ["2"]))
    java = {s: sections(f"{s}/setup.txt") for s in ("hermit", "openllet", "jfact")}
    parts = [(s, p) for s, sec in java.items() for (p, f) in sec if f == "java.txt"]
    check("PROTOCOL: Java runs (parts) / all on OpenJDK 21.0.7",
          (len(parts), all('openjdk version "21.0.7"' in java[s][(p, "java.txt")] for s, p in parts)), (10, True))
    check("PROTOCOL: Java container memory (cgroup memory.max, bytes) in every part = 18 GiB",
          sorted({java[s][(p, "cgroup-memory-max.txt")] for s, p in parts}), [str(18 * 2**30)])
    nr = sections("nrese/setup.txt")
    check("PROTOCOL: NRESE container memory (bytes) = 12 GiB / commit of release v1.5.0",
          (nr[("nrese", "cgroup-memory-max.txt")], nr[("nrese", "commit.txt")]),
          (str(12 * 2**30), "1f323e0e3ee6e61e464da6d53ce45fe162de5526"))
    kept = collections.Counter()
    for s, sec in list(java.items()) + [("nrese", nr)]:
        for (p, f), t in sec.items():
            if f.endswith(".subset.txt"):
                for m in re.finditer(r"gold-(\w+)\.ofn: kept (\d+) tests", t):
                    kept[(s, m.group(1))] += int(m.group(2))
    check("PROTOCOL: tests the parts of each Java row and NRESE kept (minimal, coverage)",
          sorted({(kept[(s, "counterexample")], kept[(s, "coverage")]) for s in ("hermit", "openllet", "jfact", "nrese")}),
          [(16714, 27955)])
    # The recorded runs used v1.0.0's runner (`git show v1.0.0:src/runsuite/run_suite.py | sha256sum`) and the
    # adapters now kept in adapters/as-run/; the files in src/runsuite/ and adapters/<system>/ have changed since, as
    # the README's "New in v1.1.0" lists.
    rs = V100_RUN_SUITE
    adapters = {"/kit/check.sh": sha256("adapters/as-run/check.sh"),
                "/kit/nrese_check.py": sha256("adapters/as-run/nrese_check.py")}
    hashes = [ln.split() for sec in list(java.values()) + [nr] for (p, f), t in sec.items() if f == "source-sha256.txt"
              for ln in t.splitlines()]
    check("PROTOCOL: runner run_suite.py as run = v1.0.0's, in every Java and NRESE part",
          sorted({h for h, f in hashes if f.endswith("run_suite.py")}), [rs])
    check("PROTOCOL: adapters as run = adapters/as-run/check.sh, adapters/as-run/nrese_check.py",
          all(h == adapters[f] for h, f in hashes if f in adapters) and sum(f in adapters for h, f in hashes) == 11, True)
    logs = {s: sections(f"{s}/setup.txt") for s in ("rustdl", "km")}
    bins = {s: sorted({ln.split()[0] for (p, f), t in sec.items() if f.startswith("run.log") for ln in t.splitlines()
                       if re.fullmatch(r"[0-9a-f]{64}  (rustdl|km)", ln)}) for s, sec in logs.items()}
    proto = open(P + "PROTOCOL-first-run.md", encoding="utf-8").read()
    check("PROTOCOL: rustdl / KM binary as run (one hash each, the one PROTOCOL-first-run.md names)",
          [len(bins["rustdl"]), len(bins["km"]), bins["rustdl"][0] in proto, bins["km"][0] in proto], [1, 1, True, True])
    rl = [ln for (p, f), t in logs["km"].items() if f.startswith("run.log") for ln in t.splitlines()
          if ln.startswith("run_suite.py sha256=")]
    check("PROTOCOL: KM shards / each checked run_suite.py = v1.0.0's", (len(rl), sorted(set(rl))), (14, [f"run_suite.py sha256={rs}"]))
    check("PROTOCOL: rustdl and KM with one thread (RAYON_NUM_THREADS=1 in the job script)",
          all(any(t.startswith("export RAYON_NUM_THREADS=1") for (p, f), t in sec.items() if f.startswith("job script"))
              for sec in logs.values()), True)
    with open(P + "machines/runs.tsv", encoding="utf-8") as f:
        runs = {r["run"]: r for r in csv.DictReader(f, delimiter="\t")}
    rows8 = ("hermit", "openllet", "jfact", "nrese", "rustdl", "km", "konclude-0.7.0", "konclude-189a00b1")
    models = {m for r in rows8 for m in runs[r]["machine"].split(" + ")}
    check("Reasoners on the Quick Core (protocol): machines of the eight rows / each machine reserved for its run",
          (sorted(models), all(runs[r]["reserved"] == "yes" for r in rows8)),
          (["AMD Ryzen 7 7800X3D", "AMD Ryzen 9 5950X"], True))
    mem = {}
    for m in ("ryzen-7-7800x3d", "ryzen-9-5950x"):
        t = open(P + f"machines/{m}.txt", encoding="utf-8").read()
        mem[m] = (re.search(r"Model name:\s+(.*)", t).group(1).strip(), int(re.search(r"MemTotal:\s+(\d+) kB", t).group(1)))
    check("PROTOCOL: machine records: models / MemTotal within 32 GiB, above 28 GiB (32 GB installed)",
          ([v[0] for v in mem.values()], all(28 * 2**20 < v[1] <= 32 * 2**20 for v in mem.values())),
          (["AMD Ryzen 7 7800X3D 8-Core Processor", "AMD Ryzen 9 5950X 16-Core Processor"], True))
    check("PROTOCOL: KM's job: memory ask 20 GiB, so its line is 22 GiB (the ask and a tenth)",
          runs["km"]["ask_gib"], "20")


def main():
    nrese = rows("nrese/results.tsv.gz")

    # "Selection and matches"
    ev = collections.Counter(r["evidence_status"] for r in nrese.values())
    check("Reasoners on the Quick Core (selection and matches): tests whose evidence is a model / a proof", (ev["model-found"], ev["proved"]), (39898, 4771))
    check("Reasoners on the Quick Core (selection and matches): tests answered 'consistent' or 'not entailed' = the model-backed ones",
          sum(1 for r in nrese.values() if r["expected"] in ("consistent", "not_entailed")), 39898)

    # "Protocol"
    per_ont = collections.Counter((r["tier"], r["ontology_id"]) for r in nrese.values())
    check("Reasoners on the Quick Core (protocol): most questions on one ontology (a Java-mode time-out removes up to)", max(per_ont.values()), 11)
    check("PROTOCOL: Java heap of the runs (adapters/as-run/check.sh) / the current adapter: no -Xmx unless given",
          ("-Xmx1536m" in open("adapters/as-run/check.sh").read(),
           'heap="${6:-}"' in open("adapters/java/check.sh").read()
           and '${heap:+-Xmx"$heap"}' in open("adapters/java/check.sh").read()), (True, True))
    pom = open("src/runner/pom.xml").read()
    check("PROTOCOL: OWL API version in src/runner/pom.xml", "<owlapi.version>5.1.20</owlapi.version>" in pom, True)
    check("Outcomes table: HermiT, Openllet, JFact versions in src/runner/pom.xml",
          [bool(re.search(rf"<artifactId>{a}</artifactId>\s*<version>{v}</version>", pom))
           for a, v in (("org.semanticweb.hermit", "1.4.5.519"), ("openllet-owlapi", "2.6.5"), ("jfact", "5.0.3"))],
          [True, True, True])
    limits = set()
    for s in ("hermit", "openllet", "jfact", "nrese", "rustdl", "km", "konclude-0.7.0", "konclude-189a00b1"):
        limits |= {r["detail"] for r in rows(f"{s}/results.tsv.gz").values() if r["verdict"] == "timeout"}
    check("Reasoners on the Quick Core (protocol): every time-out of the eight rows is the runner's 20 s", sorted(limits), ["after 20 s"])
    setup_checks()

    # The runner's modes and defaults, which the paper leaves to the README: src/runsuite/run_suite.py's options
    # (the settings themselves, not the README's prose)
    src = open("src/runsuite/run_suite.py", encoding="utf-8").read()
    default = {o: re.search(rf'"--{o}",?\s*(?:type=\w+,\s*)?default=("?[\w]+"?)', src).group(1).strip('"')
               for o in ("jobs", "timeout", "heap", "mem-mb")}
    check("Runner defaults in run_suite.py: --jobs / --timeout / --heap / --mem-mb",
          (default["jobs"], default["timeout"], default["heap"], default["mem-mb"]), ("4", "600", "None", "0"))

    # Time-outs and errors: Reading the rows: JFact
    jf, jf_ont = rows("jfact/results.tsv.gz"), rows("jfact/per-ontology-run/results.tsv.gz")
    hidden = [t for t in jf if jf_ont[t]["verdict"] == "timeout" and jf[t]["verdict"] == "fail"]
    check("RUNS: JFact differences that were time-outs with 20 s per ontology", len(hidden), 8)

    # Time-outs and errors: Openllet's minimal time-outs at 60 s in a fresh JVM
    op, fresh = rows("openllet/results.tsv.gz"), rows("openllet/fresh-jvm-60s/results.tsv.gz")
    to = [t for t, r in op.items() if r["tier"] == "counterexample" and r["verdict"] == "timeout"]
    # No answer at 60 s: Openllet's own TimeOutException, or no output when the wrapper stopped the JVM at 80 s.
    own = [t for t in to if t in fresh and "TimeOutException" in fresh[t]["detail"]]
    killed = [t for t in to if t in fresh and fresh[t]["detail"].startswith("exit 124: empty stdout")]
    check("Reasoners on the Quick Core (time-outs and errors): Openllet minimal time-outs / no answer at 60 s in a fresh JVM (own time-out + stopped at 80 s)",
          (len(to), len(own) + len(killed), f"{len(own)}+{len(killed)}"), (262, 218, "207+11"))

    # Time-outs and errors: JFact at 120 s and 4 GiB per ontology
    rel = rows("jfact/relaxed-120s-4gib/results.tsv.gz")
    sel = selection("jfact/relaxed-120s-4gib/selection.tsv")
    by_ont = collections.defaultdict(set)
    for r in jf_ont.values():
        by_ont[(r["tier"], r["ontology_id"])].add(r["verdict"])
    only_to = {o for o, v in by_ont.items() if v == {"timeout"}}
    with_diff = {o for o, v in by_ont.items() if v & {"fail", "error"}}
    check("Reasoners on the Quick Core (time-outs and errors): JFact rerun: tests / ontologies", (len(rel), len(onts(rel))), (2687, 717))
    check("Reasoners on the Quick Core (time-outs and errors): ontologies with only time-outs (20 s per ontology) / sampled of them",
          (len(only_to), len(set(sel) & only_to)), (575, 100))
    check("Reasoners on the Quick Core (time-outs and errors): every ontology with a difference or error is in the rerun", with_diff <= set(sel), True)
    un_rel = {t for t, r in rel.items() if r["verdict"] in ("timeout", "error")}
    un_before = {t for t in rel if jf_ont[t]["verdict"] in ("timeout", "error")}
    check("Reasoners on the Quick Core (time-outs and errors): unanswered (time-out or error) at 120 s / the same tests unanswered at 20 s per ontology",
          (len(un_rel), un_rel == un_before), (1137, True))

    # Time-outs and errors: KM without a limit and at 2 and 8 GiB
    km = rows("km/results.tsv.gz")
    lim = {a: rows(f"km/limits/{a}/results.tsv.gz") for a in ("none-run1", "none-run2", "8gib", "2gib")}
    t1 = {t for t, r in lim["none-run1"].items() if r["verdict"] == "timeout"}
    t2 = {t for t, r in lim["none-run2"].items() if r["verdict"] == "timeout"}
    check("Reasoners on the Quick Core (time-outs and errors): KM, no limit: ontologies / minimal time-outs in run 1 and run 2 / same tests",
          (len(onts(lim["none-run1"])), len(t1), len(t2), t1 == t2), (4, 28, 28, True))
    check("Reasoners on the Quick Core (time-outs and errors): KM, no limit: those 28 are time-outs in the outcomes table's row too", all(km[t]["verdict"] == "timeout" for t in t1), True)
    for a in ("8gib", "2gib"):
        r = lim[a]
        check(f"Reasoners on the Quick Core (time-outs and errors): KM at {a}: matches of 44 / slowest answer under 11 s",
              (sum(1 for x in r.values() if x["verdict"] == "pass"), max(int(x["ms"]) for x in r.values()) < 11000),
              (44, True))

    # Time-outs and errors: errors of the Java systems
    he = rows("hermit/results.tsv.gz")
    err = [r for r in he.values() if r["verdict"] == "error"]
    check("DETAILS: HermiT errors: NullPointerException / ontologies / all on inconsistent ones",
          (sum("NullPointerException" in r["detail"] for r in err), len({r["ontology_id"] for r in err}),
           all(r["expected"] == "inconsistent" for r in err)), (5, 5, True))
    cme = {r["ontology_id"] for r in jf.values() if r["verdict"] == "error" and "ConcurrentModificationException" in r["detail"]}
    check("DETAILS: JFact ConcurrentModificationException: ontologies", len(cme), 10)
    check("DETAILS: Openllet 'Nominal ... is not found in the KB': at least (tests naming it)",
          sum(1 for r in op.values() if r["verdict"] == "error" and "is not found in the KB" in r["detail"]), 115)

    # "Protocol" (Warned) and "Warnings and unsupported answers"
    warned = [r for r in op.values() if r["verdict"] in ("pass", "fail") and r["detail"]]
    check("DETAILS: Openllet warned matches / differences / all",
          (sum(r["verdict"] == "pass" for r in warned), sum(r["verdict"] == "fail" for r in warned), len(warned)),
          (1325, 76, 1401))
    trans = sum("ignoreTransitivity" in r["detail"] or "complex subproperty" in r["detail"] for r in warned)
    check("Reasoners on the Quick Core (protocol): Openllet's Warned answers / with a warning about ignored transitivity or complex subproperty axioms (most)",
          (len(warned), trans, trans > len(warned) / 2), (1401, 1153, True))
    clash = sum("Unexpected asserted _clash type" in r["detail"] for r in warned)
    check("Reasoners on the Quick Core (protocol): of them, with a warning about an unexpected asserted clash", clash, 248)
    for s, want in (("hermit", (5, 5)), ("jfact", (45, 45)), ("openllet", (178, 193))):
        err = [r for r in rows(f"{s}/results.tsv.gz").values() if r["verdict"] == "error"]
        check(f"Reasoners on the Quick Core (time-outs and errors): {s} errors naming an exception / errors",
              (sum(bool(re.search(r"Exception in thread|Exception:", r["detail"])) for r in err), len(err)), want)
    oerr = [r for r in op.values() if r["verdict"] == "error" and not re.search(r"Exception in thread|Exception:", r["detail"])]
    check("Reasoners on the Quick Core (time-outs and errors): Openllet's other errors: exits after warnings only",
          (len(oerr), all("WARNING" in r["detail"] for r in oerr)), (15, True))
    rd = rows("rustdl/results.tsv.gz")
    wedge = sum("consistency wedge" in r["detail"] for r in rd.values())
    check("Reasoners on the Quick Core (warnings and unsupported answers): rustdl wedge matches / unsupported counted strictly",
          (wedge, sum(r["verdict"] == "unsupported" for r in rd.values()) + wedge), (861, 26468))
    # Konclude 0.7.0 under the adapter's general rule (results-rescored.tsv.gz, tools/rescore_konclude.py)
    k7, klog = rows("konclude-0.7.0/results-rescored.tsv.gz"), rows("konclude-0.7.0/adapter-log.tsv.gz")
    rule = {t for t, r in klog.items() if r["outcome"] in ("true", "false", "consistent", "inconsistent")
            and int(r["error_lines"]) > 0}
    check("Reasoners on the Quick Core (konclude): Konclude 0.7.0: calls with step-failed lines beside an inconsistency (minimal, coverage), all Error",
          (sum(k7[t]["tier"] == "counterexample" for t in rule), sum(k7[t]["tier"] == "coverage" for t in rule),
           {k7[t]["verdict"] for t in rule}), (2879, 50, {"error"}))
    err7 = collections.Counter("step failed" if t in rule else klog[t]["rc"] for t, r in k7.items() if r["verdict"] == "error")
    kl189 = rows("konclude-189a00b1/adapter-log.tsv.gz")
    err189 = collections.Counter(kl189[t]["rc"] for t, r in rows("konclude-189a00b1/results.tsv.gz").items()
                                 if r["verdict"] == "error")
    check("Reasoners on the Quick Core (konclude): Konclude errors: 0.7.0 step-failed / segfault / killed; 189a00b1 segfault / killed",
          (err7["step failed"], err7["-11"], err7["-9"], len(err7), err189["-11"], err189["-9"], len(err189)),
          (2929, 1218, 4, 3, 122, 13, 2))
    keyed = {t for t, line in premises().items() if "HasKey(" in line}
    check("DETAILS: Konclude 0.7.0: tests with a key / of them differ", (len(keyed), sum(k7[t]["verdict"] == "fail" for t in keyed)),
          (18223, 245))

    kh = rows("konclude-189a00b1/results.tsv.gz")
    prem = premises()
    diff = [t for t, r in kh.items() if r["verdict"] == "fail"]
    check("Reasoners on the Quick Core (konclude): Konclude 189a00b1 differences / with the universal property in the premise",
          (len(diff), sum("owl:topObjectProperty" in prem[t] for t in diff)), (370, 365))

    # "Repeat runs"
    def reps(system):
        return [rows(f"{system}/repeats/r{k}/results.tsv.gz") for k in (1, 2, 3, 4)]

    def controls(system, row, runs):
        sel = selection(f"{system}/repeats/selection.tsv")
        ctl = {o for o, why in sel.items() if why == "control"}
        moved = {(row[t]["tier"], row[t]["ontology_id"]) for t in changed(row, runs)}
        return len(ctl), len(ctl & moved), sel

    hr = reps("hermit")
    n_ctl, moved_ctl, sel = controls("hermit", he, hr)
    check("Reasoners on the Quick Core (repeat runs): HermiT: tests changed over five runs / controls / controls changed", (len(changed(he, hr)), n_ctl, moved_ctl), (0, 200, 0))
    check("Reasoners on the Quick Core (repeat runs): HermiT: every ontology on which it differed or failed was repeated",
          onts(he, lambda r: r["verdict"] in ("fail", "error")) <= set(sel), True)

    jr = reps("jfact")
    ch = changed(jf, jr)
    n_ctl, moved_ctl, sel = controls("jfact", jf, jr)
    kinds = {frozenset({jf[t]["verdict"]} | {r[t]["verdict"] for r in jr if t in r}) for t in ch}
    check("Reasoners on the Quick Core (repeat runs): JFact: tests changed / all between match and differ / controls / controls changed",
          (len(ch), kinds == {frozenset({"pass", "fail"})}, n_ctl, moved_ctl), (29, True, 200, 0))
    check("Reasoners on the Quick Core (repeat runs): JFact: every ontology on which it differed or failed was repeated",
          onts(jf, lambda r: r["verdict"] in ("fail", "error")) <= set(sel), True)
    mins = [t for t in jf if jf[t]["tier"] == "counterexample"]
    always = sum(1 for t in mins if jf[t]["verdict"] == "fail" and all(r[t]["verdict"] == "fail" for r in jr if t in r))
    ever = sum(1 for t in mins if jf[t]["verdict"] == "fail" or any(r[t]["verdict"] == "fail" for r in jr if t in r))
    check("Reasoners on the Quick Core (repeat runs): JFact minimal tests that differed in all five runs / in at least one", (always, ever), (725, 754))

    orr = reps("openllet")
    ch = changed(op, orr)
    n_ctl, moved_ctl, sel = controls("openllet", op, orr)
    kinds = {frozenset({op[t]["verdict"]} | {r[t]["verdict"] for r in orr if t in r}) for t in ch}
    check("Reasoners on the Quick Core (repeat runs): Openllet: tests changed / between match and error only / controls / controls changed",
          (len(ch), kinds == {frozenset({"pass", "error"})}, n_ctl, moved_ctl), (5, True, 200, 0))
    check("Reasoners on the Quick Core (repeat runs): Openllet: every ontology with an error was repeated",
          onts(op, lambda r: r["verdict"] == "error") <= set(sel), True)
    check("Reasoners on the Quick Core (repeat runs): with 95 % confidence fewer than 1.5 %: (1 - 0.015)^200 < 0.05", (1 - 0.015) ** 200 < 0.05, True)

    # DETAILS.md "earlier variation": the earlier Java-mode runs (RUNS.md), a test varying if its verdict is not the same in
    # every run, and every ontology with such a test among the repeated ones
    def varying(runs):
        common = set(runs[0]).intersection(*runs[1:])
        return {t for t in common if len({r[t]["verdict"] for r in runs}) > 1}

    o5 = [rows(f"openllet/earlier/{a}/results.tsv.gz") for a in
          ("java-mode-20s-r0", "java-mode-20s-r1", "java-mode-20s-r2", "java-mode-120s-6gib-2w", "java-mode-120s-4gib-4w")]
    v = varying(o5)
    ov = {(o5[0][t]["tier"], o5[0][t]["ontology_id"]) for t in v}
    pf = sum(1 for t in v if {"pass", "fail"} <= {r[t]["verdict"] for r in o5})
    check("DETAILS: Openllet, five earlier runs: varying tests / their ontologies / match in one, differ in another",
          (len(v), len(ov), pf), (481, 45, 217))
    check("DETAILS: Openllet: every ontology with earlier variation was repeated", ov <= set(selection("openllet/repeats/selection.tsv")), True)
    j3 = [jf_ont] + [rows(f"jfact/earlier/java-mode-20s-r{k}/results.tsv.gz") for k in (1, 2)]
    v = varying(j3)
    jv = {(j3[0][t]["tier"], j3[0][t]["ontology_id"]) for t in v}
    check("DETAILS: JFact, three earlier runs: varying tests / their ontologies", (len(v), len(jv)), (30, 18))
    check("DETAILS: JFact: every ontology with earlier variation was repeated", jv <= set(selection("jfact/repeats/selection.tsv")), True)

    for system, n, want in (("rustdl", 2, 0), ("nrese", 1, 0)):
        runs = [rows(f"{system}/repeats/r{k}/results.tsv.gz") for k in range(1, n + 1)]
        row = rows(f"{system}/results.tsv.gz")
        check(f"Reasoners on the Quick Core (repeat runs): {system}: whole runs / tests changed", (n + 1, len(changed(row, runs))), ({"rustdl": 3, "nrese": 2}[system], want))

    kr = reps("km")
    sel = selection("km/repeats/selection.tsv")
    check("Reasoners on the Quick Core (repeat runs): KM: repeats / ontologies / tests changed", (len(kr), len(sel), len(changed(km, kr))), (4, 237, 0))
    check("Reasoners on the Quick Core (repeat runs): KM: every ontology with a difference was repeated", onts(km, lambda r: r["verdict"] == "fail") <= set(sel), True)

    # Details the paper moved out for room (per-test-results/DETAILS.md), now that their runs are here
    check("DETAILS: Openllet's 218 lie on ontologies", len({op[t]["ontology_id"] for t in own + killed}), 21)
    ch = changed(jf, jr)
    check("DETAILS: JFact repeats: ontologies of the 29 changed tests", len({jf[t]["ontology_id"] for t in ch}), 19)

    def differ_counts(row, runs):
        out = set()
        for run in [{}] + runs:
            v = {t: run.get(t, r)["verdict"] for t, r in row.items()}
            out.add(tuple(sum(1 for t in v if v[t] == "fail" and row[t]["tier"] == tier) for tier in ("counterexample", "coverage")))
        return sorted(out)

    check("DETAILS: JFact coverage differ count in each of the five runs", sorted({c for _, c in differ_counts(jf, jr)}), [55])
    ch = changed(op, orr)
    check("DETAILS: Openllet repeats: ontologies of the 5 changed tests", len({op[t]["ontology_id"] for t in ch}), 2)
    check("DETAILS: Openllet differ counts (minimal, coverage) in each of the five runs", differ_counts(op, orr), [(10724, 180)])
    per_run = [sum(1 for t, r in jf.items() if r["tier"] == "counterexample" and run.get(t, r)["verdict"] == "fail")
               for run in [{}] + jr]
    check("RUNS: JFact minimal differ count in the row and in repeats r1 to r4", per_run, [741, 745, 739, 740, 735])

    # RUNS: changed-tests.tsv lists exactly the tests whose outcome changed
    listed = collections.defaultdict(set)
    with open(P + "changed-tests.tsv", encoding="utf-8") as f:
        for r in csv.DictReader(f, delimiter="\t"):
            listed[r["system"]].add(r["test_id"])
    check("RUNS: changed-tests.tsv: tests per system (hermit, jfact, openllet, km, nrese, rustdl, konclude 0.7.0, 189a00b1)",
          tuple(len(listed[s]) for s in ("hermit", "jfact", "openllet", "km", "nrese", "rustdl", "konclude-0.7.0", "konclude-189a00b1")),
          (0, 29, 5, 0, 0, 0, 46, 52))
    check("RUNS: changed-tests.tsv: JFact's and Openllet's tests are those that changed over the five runs",
          (listed["jfact"] == changed(jf, jr), listed["openllet"] == changed(op, orr)), (True, True))

    print("ALL MATCH" if ok else "SOMETHING DIFFERS")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
