#!/usr/bin/env python3
"""A template adapter: connect any reasoner to the suite. Copy it, and replace answer() with a call to yours.

The suite's runner (`run-suite --cmd`) and the complete tier's answer_file.py call an adapter the same way and read
its output by the same rule; the contract is the repository README's section "Writing a `--cmd` Adapter":

  python3 adapter_template.py PREMISE.ofn CONCLUSION.ofn TASK

  PREMISE.ofn     the ontology, OWL 2 Functional-Style Syntax
  CONCLUSION.ofn  one axiom (SubClassOf or ClassAssertion) for TASK "entailment"; for TASK "consistency" it holds
                  SubClassOf(owl:Thing owl:Nothing), which is entailed exactly when the premise is inconsistent
  TASK            consistency | entailment

It prints one word on its last line of stdout, and the exit status says whether it ran normally:
  consistency:  consistent | inconsistent                     exit 0
  entailment:   true (the premise entails the conclusion)     exit 0
                false (it does not)                           exit 0
  either:       unknown (the reasoner does not support the input)  exit 1
These are the words this template uses; the README's table lists every word the runner accepts (for example
entailed, not_entailed, unsupported). unknown or unsupported is accepted with exit 0 or any positive exit; an answer
word only with exit 0. On an entailment question, the satisfiability questions included, an explicit "inconsistent"
is recorded as given and fails the runner's test; in an answer file of the complete tier it matches only where the
expected answer follows from a proved inconsistency.
Polarity: for A_sat the conclusion is A SubClassOf Nothing, so "true" means A is unsatisfiable and "false" that A
is satisfiable. Any other word, "error", an answer word with a non-zero exit, a crash or no output counts as an
error; a run longer than the caller's time limit counts as a timeout. The time limit is the caller's (--timeout of
run-suite and answer_file.py); an adapter sets none of its own.

As written it is a reasoner that knows nothing: every ontology is consistent and nothing follows. Run against the
suite, it shows what a result looks like and which answers differ from the expected ones.
"""

import sys


def answer(premise: str, conclusion: str, task: str) -> str:
    """Replace this with a call to your reasoner (a library call, a subprocess, an HTTP request ...).
    Return "consistent" / "inconsistent" for consistency, "true" / "false" for entailment, or "unknown"."""
    if task == "consistency":
        return "consistent"
    return "false"


def main() -> int:
    premise_path, conclusion_path, task = sys.argv[1:4]
    with open(premise_path, encoding="utf-8") as f:
        premise = f.read()
    with open(conclusion_path, encoding="utf-8") as f:
        conclusion = f.read()
    word = answer(premise, conclusion, task)
    print(word)
    return 1 if word == "unknown" else 0


if __name__ == "__main__":
    sys.exit(main())
