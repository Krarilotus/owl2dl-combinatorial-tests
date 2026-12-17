#!/usr/bin/env python3
"""Konclude adapter for the suite runner's --cmd mode (one question, one Konclude process).

usage: konclude_adapter.py KONCLUDE_BIN LOG_TSV TASK PREMISE CONCLUSION

How each question is put to Konclude (always one worker thread, -w 1):
  task consistency, or conclusion SubClassOf(owl:Thing owl:Nothing):
      Konclude consistency -w 1 -i PREMISE
      verdict from the line "... is consistent." / "... is inconsistent."
  conclusion SubClassOf(X Y):
      Konclude classification -w 1 -i PREMISE -o CLS.xml
      entailed iff the premise is reported inconsistent (message, or owl:Thing below owl:Nothing
      in the hierarchy), or Y is reachable from X in the written hierarchy (SubClassOf and
      EquivalentClasses edges, owl:Nothing below and owl:Thing above every class, reflexive,
      transitive)
  conclusion ClassAssertion(C i):
      Konclude realisation -w 1 -i PREMISE -o REAL.xml
      entailed iff the premise is reported inconsistent, C is owl:Thing, or the written types
      contain ClassAssertion(C i)

Konclude writes its log to standard output; both streams are read as one text.
Outcomes (last stdout line, read by the runner):
  unsupported  any output line saying a construct was skipped, ignored, not supported or handled
               incompletely, or a parse failure (exit 0 either way)
  error        Konclude ended on a signal (crash, or killed by the job's memory bound), exited
               non-zero, wrote an "{error}" line (other than the "'<step>' processing step failed."
               lines it prints beside "is inconsistent"), or gave no verdict / no result file (exit 1)
  true/false or consistent/inconsistent otherwise (exit 0)
A time-out is the runner's: it stops this adapter at 20 s, and Konclude, started with
PR_SET_PDEATHSIG = SIGKILL, dies with it.
Every call appends one line to LOG_TSV: test_id, rc, outcome, warning lines, error lines,
matched lines (unsupported / error reason), first non-info lines.
If KONCLUDE_DUMP_DIR is set, the raw output and result file of each call are saved there.
"""

import ctypes
import os
import re
import shutil
import signal
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET

OWL = "http://www.w3.org/2002/07/owl#"
THING = OWL + "Thing"
NOTHING = OWL + "Nothing"

UNSUPPORTED_RE = re.compile(
    r"not supported|unsupported|skipp|ignor|incomplete|approximat"
    r"|pars(?:e|er|ing)\b[^\n]*(?:error|fail)|fail[^\n]*\bpars|syntax error|cannot parse|unable to parse",
    re.I,
)
TAG_RE = re.compile(r"^\{(\w+)\}")


def die_with_parent():
    try:
        ctypes.CDLL(None).prctl(1, signal.SIGKILL)  # PR_SET_PDEATHSIG
    except Exception:
        pass
    if os.getppid() == 1:
        os._exit(137)


def prefixes_of(text):
    return {m.group(1): m.group(2) for m in re.finditer(r"Prefix\(\s*([\w-]*):\s*=\s*<([^>]*)>\s*\)", text)}


def expand(tok, prefixes):
    if tok.startswith("<") and tok.endswith(">"):
        return tok[1:-1]
    if ":" in tok:
        p, local = tok.split(":", 1)
        if p in prefixes:
            return prefixes[p] + local
    return tok


def ontology_iri(text):
    m = re.search(r"Ontology\(\s*<([^>]*)>", text)
    return m.group(1) if m else "unknown"


def test_id(premise_text, conclusion_text, task):
    p = ontology_iri(premise_text)
    c = ontology_iri(conclusion_text)
    if p.startswith("urn:owl2dl-suite:ontology:ce:"):
        tier, oid = "ce", p.rsplit(":", 1)[1]
    elif p.startswith("urn:smallscope:case:"):
        n = p.rsplit(":", 1)[1]
        tier, oid = "cov", (f"c{int(n):04d}" if n.isdigit() else n)
    else:
        tier, oid = "unk", p
    if task == "consistency" or c == "http://example.com/inconsistentOntology":
        q = "consistent"
    elif c.startswith("urn:owl2dl-suite:conclusion:"):
        q = c.rsplit(":", 1)[1]
    else:
        q = c
    return f"{tier}-{oid}-{q}".replace("\t", "_")


def parse_query(task, conclusion_text):
    if task == "consistency":
        return ("consistency",)
    prefixes = prefixes_of(conclusion_text)
    body = re.sub(r"Prefix\([^)]*\)", "", conclusion_text)
    body = re.sub(r"Declaration\((?:[^()]|\([^()]*\))*\)", "", body)
    m = re.search(r"SubClassOf\(\s*(\S+)\s+(\S+?)\s*\)", body)
    if m:
        sub, sup = expand(m.group(1), prefixes), expand(m.group(2), prefixes)
        if sub == THING and sup == NOTHING:
            return ("consistency",)
        return ("subclass", sub, sup)
    m = re.search(r"ClassAssertion\(\s*(\S+)\s+(\S+?)\s*\)", body)
    if m:
        return ("instance", expand(m.group(1), prefixes), expand(m.group(2), prefixes))
    return ("unknown", " ".join(body.split())[:200])


def xml_iri(elem, prefixes):
    if "IRI" in elem.attrib:
        return elem.attrib["IRI"]
    abbr = elem.attrib.get("abbreviatedIRI")
    if abbr and ":" in abbr:
        p, local = abbr.split(":", 1)
        return prefixes.get(p, "") + local
    return abbr


def local(tag):
    return tag.split("}", 1)[1] if "}" in tag else tag


def read_xml(path):
    root = ET.parse(path).getroot()
    prefixes = {"owl": OWL, "": OWL}
    for ch in root:
        if local(ch.tag) == "Prefix":
            prefixes[ch.attrib.get("name", "")] = ch.attrib.get("IRI", "")
    return root, prefixes


def hierarchy(path):
    root, prefixes = read_xml(path)
    edges = {}

    def edge(u, v):
        edges.setdefault(u, set()).add(v)
        edges.setdefault(v, set())

    for ch in root:
        t = local(ch.tag)
        if t in ("SubClassOf", "EquivalentClasses"):
            iris = [xml_iri(c, prefixes) for c in ch if local(c.tag) == "Class"]
            if t == "SubClassOf" and len(iris) == 2:
                edge(iris[0], iris[1])
            elif t == "EquivalentClasses":
                for a in iris:
                    for b in iris:
                        if a != b:
                            edge(a, b)
        elif t == "Declaration":
            for c in ch:
                if local(c.tag) == "Class":
                    edges.setdefault(xml_iri(c, prefixes), set())
    for n in list(edges) + [THING, NOTHING]:
        edge(n, THING)
        edge(NOTHING, n)

    def reach(start):
        seen, stack = {start}, [start]
        while stack:
            for nxt in edges.get(stack.pop(), ()):
                if nxt not in seen:
                    seen.add(nxt)
                    stack.append(nxt)
        return seen

    return reach


def types_of(path):
    root, prefixes = read_xml(path)
    out = set()
    for ch in root:
        if local(ch.tag) == "ClassAssertion":
            cls = ind = None
            for c in ch:
                if local(c.tag) == "Class":
                    cls = xml_iri(c, prefixes)
                elif local(c.tag) in ("NamedIndividual", "AnonymousIndividual"):
                    ind = xml_iri(c, prefixes) or c.attrib.get("nodeID")
            if cls and ind:
                out.add((ind, cls))
    return out


def clean(s, n=300):
    return " ".join(s.split())[:n].replace("\t", " ")


def main():
    if len(sys.argv) < 6:
        print("usage: konclude_adapter.py BIN LOG TASK PREMISE CONCLUSION", file=sys.stderr)
        print("error")
        return 2
    binary, log_path, task, premise, conclusion = sys.argv[1:6]
    with open(premise, encoding="utf-8") as f:
        ptext = f.read()
    try:
        with open(conclusion, encoding="utf-8") as f:
            ctext = f.read()
    except OSError:
        ctext = ""
    tid = test_id(ptext, ctext, task)
    query = parse_query(task, ctext)

    def log(rc, outcome, warn_lines, err_lines, reason, other_lines):
        rec = "\t".join([
            tid, str(rc), outcome, str(len(warn_lines)), str(len(err_lines)), clean(reason),
            clean(" | ".join(dict.fromkeys(other_lines)), 600),
        ])
        with open(log_path, "a", encoding="utf-8") as f:
            f.write(rec + "\n")

    if query[0] == "unknown":
        log(0, "unsupported", [], [], "conclusion axiom not handled: " + query[1], [])
        print("unsupported")
        return 0

    work = tempfile.mkdtemp(prefix="konclude-")
    try:
        if query[0] == "consistency":
            result = None
            cmd = [binary, "consistency", "-w", "1", "-i", premise]
        elif query[0] == "subclass":
            result = os.path.join(work, "cls.xml")
            cmd = [binary, "classification", "-w", "1", "-i", premise, "-o", result]
        else:
            result = os.path.join(work, "real.xml")
            cmd = [binary, "realisation", "-w", "1", "-i", premise, "-o", result]
        dump = os.environ.get("KONCLUDE_DUMP_DIR")
        if not dump:
            try:
                proc = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True,
                                      errors="replace", preexec_fn=die_with_parent, timeout=60, cwd=work)
                rc, text = proc.returncode, proc.stdout + "\n" + proc.stderr
            except subprocess.TimeoutExpired as e:
                rc, text = -9, "adapter's own 60 s guard stopped Konclude"
        else:
            # Raw-output mode (raw run of 15 Dec): Konclude's standard output and error go straight into
            # DUMP/<test>.txt as they are written, so a call the runner stops at 20 s leaves its partial
            # output; the file's text after the command line is what the rules below read.
            os.makedirs(dump, exist_ok=True)
            raw_path = os.path.join(dump, tid + ".txt")
            with open(raw_path, "w", encoding="utf-8") as f:
                f.write("$ " + " ".join(cmd[1:]) + "\n")
                f.flush()
                try:
                    proc = subprocess.run(cmd, stdout=f, stderr=subprocess.STDOUT,
                                          preexec_fn=die_with_parent, timeout=60, cwd=work)
                    rc = proc.returncode
                except subprocess.TimeoutExpired:
                    rc = -9
            with open(raw_path, encoding="utf-8", errors="replace") as f:
                text = f.read().split("\n", 1)[1]
            if rc == -9 and not text.strip():
                text = "adapter's own 60 s guard stopped Konclude"
            with open(raw_path, "a", encoding="utf-8") as f:
                f.write(f"\nrc={rc}\n")
            if result and os.path.exists(result):
                shutil.copy(result, os.path.join(dump, tid + ".xml"))

        lines = [ln.strip() for ln in text.splitlines() if ln.strip()]
        tags = [(TAG_RE.match(ln).group(1).lower() if TAG_RE.match(ln) else "") for ln in lines]
        warn_lines = [ln for ln, t in zip(lines, tags) if t == "warning"]
        err_lines = [ln for ln, t in zip(lines, tags) if t == "error"]
        other = [re.sub(r"\d\d:\d\d:\d\d:\d\d\d ", "", ln) for ln, t in zip(lines, tags) if t != "info"]
        other = [ln for ln in other if not ln.startswith("$ ")]

        def finish(outcome, reason, code):
            log(rc, outcome, warn_lines, err_lines, reason, other)
            if code:
                print(reason, file=sys.stderr)
            print(outcome)
            return code

        if rc < 0:
            return finish("error", f"Konclude ended on signal {-rc}", 1)
        unsup = [ln for ln in lines if UNSUPPORTED_RE.search(ln)]
        if unsup:
            return finish("unsupported", unsup[0], 0)
        incons = bool(re.search(r"\bis\s+inconsistent\b", text, re.I))
        cons = bool(re.search(r"\bis\s+consistent\b", text, re.I))
        # On an inconsistent premise, classification and realisation print "'<step>' processing step
        # failed." {error} lines beside "... is inconsistent." (found by a probe on w0007):
        # that pair is Konclude's report of inconsistency. Any other {error} line is an error.
        step_failed = re.compile(r">> '[\w-]+' processing step failed\.$")
        real_errors = [ln for ln in err_lines if not (incons and step_failed.search(ln))]
        if real_errors:
            return finish("error", "Konclude error line: " + real_errors[0], 1)
        if rc != 0:
            return finish("error", f"Konclude exit {rc}: " + (other[0] if other else ""), 1)
        if query[0] == "consistency":
            if incons == cons:
                return finish("error", "no consistency verdict", 1)
            if task == "consistency":
                return finish("inconsistent" if incons else "consistent", "", 0)
            return finish("true" if incons else "false", "", 0)
        if incons:
            return finish("true", "", 0)
        if not os.path.exists(result):
            return finish("error", "no result file", 1)
        try:
            if query[0] == "subclass":
                reach = hierarchy(result)
                if NOTHING in reach(THING) or query[1] in (query[2], NOTHING) or query[2] == THING:
                    return finish("true", "", 0)
                return finish("true" if query[2] in reach(query[1]) else "false", "", 0)
            cls, ind = query[1], query[2]
            if cls == THING:
                return finish("true", "", 0)
            return finish("true" if (ind, cls) in types_of(result) else "false", "", 0)
        except ET.ParseError as e:
            return finish("error", f"result file not readable: {e}", 1)
    finally:
        shutil.rmtree(work, ignore_errors=True)


if __name__ == "__main__":
    sys.exit(main())
