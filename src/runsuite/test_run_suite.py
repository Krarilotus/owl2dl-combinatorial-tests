#!/usr/bin/env python3
"""Unit tests for run-suite CLI behavior, adapter polarity, crash handling, and CI exit codes."""

from __future__ import annotations

import pathlib
import subprocess
import sys
import tempfile
import unittest

RUN_SUITE = pathlib.Path(__file__).resolve().parent / "run_suite.py"

MINI_MANIFEST = """Prefix(:=<http://example.org/owl2dl-suite/test#>)
Prefix(test:=<http://www.w3.org/2007/OWL/testOntology#>)
Prefix(suite:=<http://example.org/owl2dl-suite/schema#>)
Prefix(owl:=<http://www.w3.org/2002/07/owl#>)
Prefix(xsd:=<http://www.w3.org/2001/XMLSchema#>)
Ontology(<http://example.org/mini>
  ClassAssertion(test:ConsistencyTest :t_cons)
  DataPropertyAssertion(test:identifier :t_cons "t_cons"^^xsd:string)
  DataPropertyAssertion(suite:tier :t_cons "counterexample"^^xsd:string)
  DataPropertyAssertion(suite:ontologyId :t_cons "w0001"^^xsd:string)
  DataPropertyAssertion(suite:classLabel :t_cons "H5"^^xsd:string)
  DataPropertyAssertion(suite:question :t_cons "consistent"^^xsd:string)
  DataPropertyAssertion(suite:evidenceStatus :t_cons "model-found"^^xsd:string)
  DataPropertyAssertion(suite:evidencePath :t_cons "evidence/counterexample/w0001/consistent.out"^^xsd:string)
  DataPropertyAssertion(test:fsPremiseOntology :t_cons "Prefix(:=<http://example.org/t#>) Ontology(<http://example.org/t> ClassAssertion(:A :a))"^^xsd:string)
  ClassAssertion(test:PositiveEntailmentTest :t_ent)
  DataPropertyAssertion(test:identifier :t_ent "t_ent"^^xsd:string)
  DataPropertyAssertion(suite:tier :t_ent "counterexample"^^xsd:string)
  DataPropertyAssertion(suite:ontologyId :t_ent "w0048"^^xsd:string)
  DataPropertyAssertion(suite:classLabel :t_ent "O1"^^xsd:string)
  DataPropertyAssertion(suite:question :t_ent "B_sub_A"^^xsd:string)
  DataPropertyAssertion(suite:evidenceStatus :t_ent "proved"^^xsd:string)
  DataPropertyAssertion(suite:evidencePath :t_ent "evidence/counterexample/w0048/B_sub_A.out"^^xsd:string)
  DataPropertyAssertion(test:fsPremiseOntology :t_ent "Prefix(:=<http://example.org/t#>) Ontology(<http://example.org/t> SubClassOf(owl:Thing :A))"^^xsd:string)
  DataPropertyAssertion(test:fsConclusionOntology :t_ent "Prefix(:=<http://example.org/t#>) Ontology(<http://example.org/t> SubClassOf(:B :A))"^^xsd:string)
)
"""


def run_cli(manifest: pathlib.Path, out_dir: pathlib.Path, cmd_template: str, extra: list[str]) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        [
            sys.executable,
            str(RUN_SUITE),
            "--manifest",
            str(manifest),
            "--cmd",
            cmd_template,
            "--out",
            str(out_dir),
            "--jobs",
            "1",
            "--mem-mb",
            "0",
            *extra,
        ],
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
        check=False,
    )


class TestRunSuiteCLI(unittest.TestCase):
    def setUp(self) -> None:
        self._tmp = tempfile.TemporaryDirectory()
        self.tmp = pathlib.Path(self._tmp.name)
        self.manifest = self.tmp / "mini.ofn"
        self.manifest.write_text(MINI_MANIFEST, encoding="utf-8")

    def tearDown(self) -> None:
        self._tmp.cleanup()

    def _write_adapter(self, name: str, body: str) -> str:
        script = self.tmp / f"{name}.py"
        script.write_text(body, encoding="utf-8")
        py = sys.executable.replace("\\", "/")
        sc = str(script).replace("\\", "/")
        return f'"{py}" "{sc}" {{task}}'

    def test_ci_passes_on_correct_adapter_and_verifies_consistency_polarity(self) -> None:
        cmd = self._write_adapter(
            "good",
            "import sys\nprint('false' if sys.argv[1] == 'consistency' else 'true')\n",
        )
        out = self.tmp / "out-good"
        res = run_cli(self.manifest, out, cmd, ["--fail-on-fail"])
        self.assertEqual(res.returncode, 0, res.stderr)
        rows = [ln.split("\t") for ln in (out / "results.tsv").read_text(encoding="utf-8").splitlines()[1:]]
        self.assertEqual([r[8] for r in rows], ["pass", "pass"])

    def test_ci_fails_on_wrong_adapter_and_records_evidence_path(self) -> None:
        cmd = self._write_adapter("wrong", "print('false')\n")
        out = self.tmp / "out-wrong"
        res = run_cli(self.manifest, out, cmd, ["--fail-on-fail"])
        self.assertEqual(res.returncode, 1)
        fail_lines = (out / "failures.tsv").read_text(encoding="utf-8").splitlines()
        self.assertEqual(len(fail_lines), 2)
        self.assertIn("evidence/counterexample/w0048/B_sub_A.out", fail_lines[1])
        # Without --fail-on-fail, benchmark collection exits 0 while still writing failures.tsv.
        res_bench = run_cli(self.manifest, self.tmp / "out-bench", cmd, [])
        self.assertEqual(res_bench.returncode, 0)

    def test_crash_after_recognized_token_is_error_never_pass(self) -> None:
        cmd = self._write_adapter(
            "crash",
            "import sys\nprint('false' if sys.argv[1] == 'consistency' else 'true')\nsys.exit(2)\n",
        )
        out = self.tmp / "out-crash"
        res = run_cli(self.manifest, out, cmd, ["--fail-on-fail"])
        self.assertEqual(res.returncode, 1)
        rows = [ln.split("\t") for ln in (out / "results.tsv").read_text(encoding="utf-8").splitlines()[1:]]
        self.assertEqual([r[8] for r in rows], ["error", "error"])
        self.assertTrue(all("exit 2" in r[12] for r in rows))

    def test_unsupported_with_nonzero_exit_is_unsupported_not_error(self) -> None:
        cmd = self._write_adapter("unsup", "import sys\nprint('unknown')\nsys.exit(2)\n")
        out = self.tmp / "out-unsup"
        res = run_cli(self.manifest, out, cmd, ["--fail-on-fail"])
        self.assertEqual(res.returncode, 0, res.stderr)
        rows = [ln.split("\t") for ln in (out / "results.tsv").read_text(encoding="utf-8").splitlines()[1:]]
        self.assertEqual([r[8] for r in rows], ["unsupported", "unsupported"])
        self.assertTrue(all("exit 2" in r[12] for r in rows))

    def test_observation_error_does_not_fail_ci_when_scored_pass(self) -> None:
        obs_manifest = MINI_MANIFEST.replace(
            "\n)\n",
            """
  ClassAssertion(suite:Observation :t_obs)
  DataPropertyAssertion(test:identifier :t_obs "t_obs"^^xsd:string)
  DataPropertyAssertion(suite:tier :t_obs "coverage"^^xsd:string)
  DataPropertyAssertion(suite:ontologyId :t_obs "c0001"^^xsd:string)
  DataPropertyAssertion(suite:classLabel :t_obs "triple-set"^^xsd:string)
  DataPropertyAssertion(suite:question :t_obs "consistent"^^xsd:string)
  DataPropertyAssertion(suite:evidenceStatus :t_obs "unsettled"^^xsd:string)
  DataPropertyAssertion(suite:evidencePath :t_obs ""^^xsd:string)
  DataPropertyAssertion(test:fsPremiseOntology :t_obs "Prefix(:=<http://example.org/scope#>) Ontology(<http://example.org/obs> ClassAssertion(:B :b))"^^xsd:string)
)
""",
        )
        m = self.tmp / "with_obs.ofn"
        m.write_text(obs_manifest, encoding="utf-8")
        # Return valid answers for scored tests, but crash on the observation premise.
        cmd = self._write_adapter(
            "obs_err",
            (
                "import pathlib, sys\n"
                "premise = pathlib.Path(sys.argv[2]).read_text(encoding='utf-8')\n"
                "if 'example.org/obs' in premise:\n"
                "    sys.exit(2)\n"
                "print('false' if sys.argv[1] == 'consistency' else 'true')\n"
            ),
        )
        cmd = cmd + " {premise}"
        out = self.tmp / "out-obs"
        res = run_cli(m, out, cmd, ["--fail-on-fail"])
        self.assertEqual(res.returncode, 0, res.stderr)
        rows = [ln.split("\t") for ln in (out / "results.tsv").read_text(encoding="utf-8").splitlines()[1:]]
        by_id = {r[0]: (r[5], r[8]) for r in rows}
        self.assertEqual(by_id["t_cons"], ("ConsistencyTest", "pass"))
        self.assertEqual(by_id["t_ent"], ("PositiveEntailmentTest", "pass"))
        self.assertEqual(by_id["t_obs"], ("Observation", "error"))


if __name__ == "__main__":
    unittest.main()
