"""NRESE 1.5.0 under the released runner's --cmd mode: one question, one fresh dl_classify.

usage: nrese_check.py DL_CLASSIFY TASK PREMISE.ofn CONCLUSION.ofn [T]
  TASK: the runner's {task}, "consistency" or "entailment".
  T: the runner's time limit in seconds, its {timeout}; default 600, the runner's default (the first run used 20).

Each call runs the released example program `dl_classify` once on the premise with no
option but its output files (no --timeout, no budget: the program's defaults), then reads
the answer off what it wrote:
  - consistency: the consistency verdict at the end of its stderr summary line;
  - SubClassOf(X Y) (A_sat, B_sat, A_sub_B, B_sub_A, Top_sub_A, Top_sub_B): its canonical
    taxonomy (--tax);
  - ClassAssertion(C a) (a_in_A, ...): its canonical realisation (--real) with the taxonomy.
Mapping, the same for every question:
  - any `incomplete:` line, or the verdict `unknown`: prints `unsupported ...`;
  - an inconsistent premise on an entailment question: prints `inconsistent` (as the OWL API
    adapter smallscope.CheckEntailment does);
  - a nonzero exit of the program: exits with its code (the runner scores it `error`);
  - else `true`/`false` (entailment) or `consistent`/`inconsistent`.
stderr: every line the program wrote except its two fixed report lines (the summary
`N triples; ...` and `profile ...`), so that the runner keeps its first warning, if any.
The program runs under `timeout -s KILL T+1` (601 s by default; 21 s in the first run): if the runner stops this script
at its T seconds, the program cannot outlive it by more than a second.
If NRESE_KEEP names a directory, the program's files are kept there for a hand check, one
folder per call: <sha1 of the premise file>-<question>.
"""
import hashlib
import os
import re
import shutil
import subprocess
import sys
import tempfile

THING = "http://www.w3.org/2002/07/owl#Thing"
NOTHING = "http://www.w3.org/2002/07/owl#Nothing"
SUMMARY = re.compile(r"^\d+ triples; .* (consistent|inconsistent|unknown)$")


def prefixes(doc):
    out = {"owl:": "http://www.w3.org/2002/07/owl#"}
    for p, iri in re.findall(r"Prefix\(\s*([A-Za-z0-9_-]*:)\s*=\s*<([^>]*)>\s*\)", doc):
        out[p] = iri
    return out


def expand(term, px):
    if term.startswith("<") and term.endswith(">"):
        return term[1:-1]
    for p, iri in px.items():
        if term.startswith(p):
            return iri + term[len(p):]
    raise ValueError(f"unknown prefix in {term}")


def question(doc):
    """(kind, sub, sup) for SubClassOf, (kind, class, individual) for ClassAssertion."""
    px = prefixes(doc)
    m = re.search(r"SubClassOf\(\s*(\S+)\s+(\S+?)\s*\)", doc)
    if m:
        return "sub", expand(m.group(1), px), expand(m.group(2), px)
    m = re.search(r"ClassAssertion\(\s*(\S+)\s+(\S+?)\s*\)", doc)
    if m:
        return "member", expand(m.group(1), px), expand(m.group(2), px)
    raise ValueError("conclusion is neither SubClassOf nor ClassAssertion")


class Taxonomy:
    def __init__(self, text):
        self.rep, self.up = {}, {}
        for line in text.splitlines():
            p = line.split()
            if len(p) == 3 and p[0] == "=":
                self.rep[p[2]] = p[1]
            elif len(p) == 3 and p[0] == "<":
                self.up.setdefault(p[1], set()).add(p[2])
        self.absent = []

    def rep_of(self, c):
        if c in (THING, NOTHING):
            return c
        if c not in self.rep:
            # Not in the program's taxonomy: a class the premise doesn't constrain. Noted on
            # stderr, answered as such (its own representative, below owl:Thing only).
            self.absent.append(c)
            return c
        return self.rep[c]

    def above(self, r):
        seen, todo = {r, THING}, [r]
        while todo:
            for s in self.up.get(todo.pop(), ()):
                if s not in seen:
                    seen.add(s)
                    todo.append(s)
        return seen

    def below(self, x_rep, y_rep):
        return x_rep == NOTHING or y_rep == THING or y_rep in self.above(x_rep)


def main():
    exe, task, premise, conclusion = sys.argv[1:5]
    limit = int(sys.argv[5]) if len(sys.argv) > 5 else 600
    conc = open(conclusion, encoding="utf-8").read()
    if task == "consistency":
        kind, q = "consistent", None
    else:
        q = question(conc)
        m = re.search(r"urn:owl2dl-suite:conclusion:(\w+)", conc)
        kind = m.group(1) if m else q[0]
    tmp = tempfile.mkdtemp(prefix="nrese-")
    try:
        tax, real = os.path.join(tmp, "tax.txt"), os.path.join(tmp, "real.txt")
        argv = ["timeout", "-s", "KILL", str(limit + 1), exe, "--tax", tax]
        if q and q[0] == "member":
            argv += ["--real", real]
        argv.append(premise)
        p = subprocess.run(argv, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        keep = os.environ.get("NRESE_KEEP")
        if keep:
            with open(premise, "rb") as f:
                d = os.path.join(keep, hashlib.sha1(f.read()).hexdigest() + "-" + kind)
            os.makedirs(d, exist_ok=True)
            for name in ("tax.txt", "real.txt"):
                if os.path.exists(os.path.join(tmp, name)):
                    shutil.copy(os.path.join(tmp, name), d)
            for name, text in (("stdout.txt", p.stdout), ("stderr.txt", p.stderr),
                               ("rc.txt", f"{p.returncode}\n"), ("argv.txt", " ".join(argv[4:]) + "\n")):
                with open(os.path.join(d, name), "w", encoding="utf-8") as f:
                    f.write(text)
        verdict, warnings = None, []
        for line in p.stderr.splitlines():
            m = SUMMARY.match(line.strip())
            if m:
                verdict = m.group(1)
            elif line.strip() and not line.startswith("profile "):
                warnings.append(line.strip())
        if p.returncode != 0:
            sys.stderr.write(" | ".join(warnings)[:400] + "\n")
            print(f"error exit {p.returncode}")
            return p.returncode
        incomplete = [l for l in p.stdout.splitlines() if l.startswith("incomplete:")]
        answer = None
        if incomplete:
            answer = "unsupported " + incomplete[0][:180]
        elif verdict is None:
            answer = "error no consistency verdict on stderr"
        elif verdict == "unknown":
            answer = "unsupported consistency unknown"
        elif task == "consistency":
            answer = verdict
        elif verdict == "inconsistent":
            answer = "inconsistent"
        else:
            t = Taxonomy(open(tax, encoding="utf-8").read())
            if q[0] == "sub":
                ok = t.below(t.rep_of(q[1]), t.rep_of(q[2]))
            else:
                cls, ind = t.rep_of(q[1]), q[2]
                types = []
                for line in open(real, encoding="utf-8").read().splitlines():
                    f = line.split()
                    if len(f) == 3 and f[0] == "a" and f[1] == ind:
                        types.append(f[2])
                ok = cls == THING or any(t.below(d, cls) for d in (types or [THING]))
            if t.absent:
                warnings.append("adapter: not in taxonomy: " + " ".join(sorted(set(t.absent))))
            answer = "true" if ok else "false"
        if warnings:
            sys.stderr.write(" | ".join(warnings)[:400] + "\n")
        print(answer)
        return 0
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


if __name__ == "__main__":
    sys.exit(main())
