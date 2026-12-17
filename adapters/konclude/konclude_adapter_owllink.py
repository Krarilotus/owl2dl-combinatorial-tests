#!/usr/bin/env python3
"""Konclude adapter for the suite runner's --cmd mode through OWLlink (the interface Konclude's developers test with).

usage: konclude_adapter_owllink.py KONCLUDE_BIN LOG_TSV TASK PREMISE CONCLUSION

One question, one Konclude process: `Konclude owllinkfile -w 1 -i request.xml -o response.xml`, the request in the form
of Konclude's own conformance cases (Tests/cases/owl2dl-combinatorial/o2c-*-request.xml at 8d2f7874): CreateKB,
LoadOntologies with file:premise.fss, IsKBSatisfiable, then for an entailment question the one IsEntailed of its
conclusion axiom (SubClassOf of two classes, or ClassAssertion), ReleaseKB.
Answer: the consistency question from IsKBSatisfiable; an entailment question is entailed when the KB is not
satisfiable, else by the IsEntailed answer. Everything else is read exactly as konclude_adapter_raw.py reads it (the
same helpers, the same closed list of construct messages, the same error rules, the same guard, premise.fss); in
addition any element of the response whose name ends in "Error" makes an Error, and a missing answer makes an Error.
"""
import importlib.util
import os
import re
import shutil
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET

HERE = os.path.dirname(os.path.abspath(__file__))
_spec = importlib.util.spec_from_file_location("kar", os.path.join(HERE, "konclude_adapter_raw.py"))
kar = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(kar)
test_id = kar.test_id  # the measuring script names each call by the adapter module's test_id


def axiom_xml(query):
    if query[0] == "subclass":
        return f'<owl:SubClassOf><owl:Class IRI="{query[1]}"/><owl:Class IRI="{query[2]}"/></owl:SubClassOf>'
    return (f'<owl:ClassAssertion><owl:Class IRI="{query[1]}"/>'
            f'<owl:NamedIndividual IRI="{query[2]}"/></owl:ClassAssertion>')


def request(premise_name, query):
    kb = "http://konclude.test/kb/q"
    lines = ['<?xml version="1.0" encoding="UTF-8"?>',
             '<RequestMessage xmlns="http://www.owllink.org/owllink#" xmlns:owl="http://www.w3.org/2002/07/owl#">',
             f'  <CreateKB kb="{kb}"/>',
             f'  <LoadOntologies kb="{kb}"><OntologyIRI IRI="file:{premise_name}"/></LoadOntologies>',
             f'  <IsKBSatisfiable kb="{kb}"/>']
    if query[0] != "consistency":
        lines.append(f'  <IsEntailed kb="{kb}">{axiom_xml(query)}</IsEntailed>')
    lines += [f'  <ReleaseKB kb="{kb}"/>', "</RequestMessage>", ""]
    return "\n".join(lines)


def read_response(path):
    """(booleans in order, error element texts)."""
    root = ET.parse(path).getroot()
    bools, errors = [], []
    for el in root.iter():
        name = kar.local(el.tag)
        if name == "BooleanResponse":
            bools.append(el.attrib.get("result") == "true")
        elif name.endswith("Error"):
            errors.append(f"{name}: {el.attrib.get('error', '')} {(el.text or '').strip()}".strip())
    return bools, errors


def main():
    if len(sys.argv) < 6:
        print("usage: konclude_adapter_owllink.py BIN LOG TASK PREMISE CONCLUSION", file=sys.stderr)
        print("error")
        return 2
    binary, log_path, task, premise, conclusion = sys.argv[1:6]
    ptext = open(premise, encoding="utf-8").read()
    try:
        ctext = open(conclusion, encoding="utf-8").read()
    except OSError:
        ctext = ""
    tid = kar.test_id(ptext, ctext, task)
    query = kar.parse_query(task, ctext)

    def log(rc, outcome, warn_lines, err_lines, reason, other_lines):
        rec = "\t".join([tid, str(rc), outcome, str(len(warn_lines)), str(len(err_lines)), kar.clean(reason),
                         kar.clean(" | ".join(dict.fromkeys(other_lines)), 600)])
        with open(log_path, "a", encoding="utf-8") as f:
            f.write(rec + "\n")

    if query[0] == "unknown":
        log(0, "unsupported", [], [], "conclusion axiom not handled: " + query[1], [])
        print("unsupported")
        return 0
    work = tempfile.mkdtemp(prefix="konclude-")
    try:
        shutil.copyfile(premise, os.path.join(work, "premise.fss"))
        req, resp = os.path.join(work, "request.xml"), os.path.join(work, "response.xml")
        with open(req, "w", encoding="utf-8", newline="\n") as f:
            f.write(request("premise.fss", query))
        cmd = [binary, "owllinkfile", "-w", "1", "-i", req, "-o", resp]
        dump = os.environ.get("KONCLUDE_DUMP_DIR")
        raw_path = os.path.join(dump, tid + ".txt") if dump else os.path.join(work, "out.txt")
        if dump:
            os.makedirs(dump, exist_ok=True)
        with open(raw_path, "w", encoding="utf-8") as f:
            f.write("$ " + " ".join(cmd[1:]) + "\n")
            f.flush()
            try:
                rc = subprocess.run(cmd, stdout=f, stderr=subprocess.STDOUT, preexec_fn=kar.die_with_parent,
                                    timeout=kar.GUARD_S, cwd=work).returncode
            except subprocess.TimeoutExpired:
                rc = -9
        with open(raw_path, encoding="utf-8", errors="replace") as f:
            text = f.read().split("\n", 1)[1]
        with open(raw_path, "a", encoding="utf-8") as f:
            f.write(f"\nrc={rc}\n")
        if dump:
            shutil.copy(req, os.path.join(dump, tid + "-request.xml"))
            if os.path.exists(resp):
                shutil.copy(resp, os.path.join(dump, tid + "-response.xml"))
        lines = [ln.strip() for ln in text.splitlines() if ln.strip()]
        tags = [(kar.TAG_RE.match(ln).group(1).lower() if kar.TAG_RE.match(ln) else "") for ln in lines]
        warn_lines = [ln for ln, t in zip(lines, tags) if t == "warning"]
        err_lines = [ln for ln, t in zip(lines, tags) if t == "error"]
        other = [re.sub(r"\d\d:\d\d:\d\d:\d\d\d ", "", ln) for ln, t in zip(lines, tags) if t != "info"]

        def finish(outcome, reason, code):
            log(rc, outcome, warn_lines, err_lines, reason, other)
            if code:
                print(reason, file=sys.stderr)
            print(outcome)
            return code

        if rc < 0:
            return finish("error", f"Konclude ended on signal {-rc}", 1)
        unsup = [ln for ln in lines if kar.UNSUPPORTED_RE.search(ln) and not kar.NOT_A_CONSTRUCT_RE.search(ln)]
        if unsup:
            return finish("unsupported", unsup[0], 0)
        if err_lines:
            return finish("error", "Konclude error line: " + err_lines[0], 1)
        if rc != 0:
            return finish("error", f"Konclude exit {rc}: " + (other[0] if other else ""), 1)
        if not os.path.exists(resp):
            return finish("error", "no response file", 1)
        try:
            bools, errors = read_response(resp)
        except ET.ParseError as e:
            return finish("error", f"response not readable: {e}", 1)
        if errors:
            return finish("error", "OWLlink " + errors[0], 1)
        want = 1 if query[0] == "consistency" else 2
        if len(bools) < want:
            return finish("error", f"{len(bools)} answers in the response, {want} asked", 1)
        kb_sat = bools[0]
        if query[0] == "consistency":
            return finish("consistent" if kb_sat else "inconsistent", "", 0)
        if not kb_sat:
            return finish("true", "", 0)
        return finish("true" if bools[1] else "false", "", 0)
    finally:
        shutil.rmtree(work, ignore_errors=True)


if __name__ == "__main__":
    sys.exit(main())
