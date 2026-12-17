#!/usr/bin/env python3
"""Unit tests for run-suite CLI behavior, adapter polarity, crash handling, and CI exit codes."""

from __future__ import annotations

import importlib.util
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

    # Spec (v1.1.0, README "Using run-suite in CI"): when no scored test gets an answer, the summary says that no
    # answer was compared (never "no failures"), and --require-answers exits 1.
    def test_nothing_answered_is_reported_and_fails_require_answers(self) -> None:
        cmd = self._write_adapter("unknown", "import sys\nprint('unknown')\nsys.exit(1)\n")
        res = run_cli(self.manifest, self.tmp / "out-none", cmd, ["--require-answers"])
        self.assertEqual(res.returncode, 1)
        summary = (self.tmp / "out-none" / "summary.md").read_text(encoding="utf-8")
        self.assertIn("Answers compared with the expected answer: **0**", summary)
        self.assertIn("No answer was compared", summary)
        self.assertEqual(run_cli(self.manifest, self.tmp / "out-none2", cmd, []).returncode, 0)

    # Spec (same): with answers compared and none differing, --require-answers exits 0 and the summary counts them.
    def test_answers_compared_are_counted(self) -> None:
        cmd = self._write_adapter("good2", "import sys\nprint('false' if sys.argv[1] == 'consistency' else 'true')\n")
        res = run_cli(self.manifest, self.tmp / "out-cmp", cmd, ["--require-answers"])
        self.assertEqual(res.returncode, 0, res.stderr)
        summary = (self.tmp / "out-cmp" / "summary.md").read_text(encoding="utf-8")
        self.assertIn("Answers compared with the expected answer: **2** (pass 2, fail 0)", summary)
        self.assertIn("No answer differs from the expected answer.", summary)

    # Spec (v1.1.0, README "Quickstart"): --ontologies and --limit-ontologies run all tests of the chosen ontologies
    # and no other test; an id the manifests do not hold is refused.
    def test_slice_by_ontology_keeps_whole_ontologies(self) -> None:
        extra = """
  ClassAssertion(test:NegativeEntailmentTest :t_cons2)
  DataPropertyAssertion(test:identifier :t_cons2 "t_cons2"^^xsd:string)
  DataPropertyAssertion(suite:tier :t_cons2 "counterexample"^^xsd:string)
  DataPropertyAssertion(suite:ontologyId :t_cons2 "w0001"^^xsd:string)
  DataPropertyAssertion(suite:question :t_cons2 "A_sat"^^xsd:string)
  DataPropertyAssertion(test:fsPremiseOntology :t_cons2 "Prefix(:=<http://example.org/t#>) Ontology(<http://example.org/t> ClassAssertion(:A :a))"^^xsd:string)
  DataPropertyAssertion(test:fsNonConclusionOntology :t_cons2 "Prefix(:=<http://example.org/t#>) Ontology(<http://example.org/t> SubClassOf(:A owl:Nothing))"^^xsd:string)
)
"""
        m = self.tmp / "three.ofn"
        m.write_text(MINI_MANIFEST.replace("\n)\n", extra), encoding="utf-8")
        cmd = self._write_adapter("any", "print('false')\n")

        def ids(out: pathlib.Path) -> list[str]:
            return sorted(ln.split("\t")[0] for ln in (out / "results.tsv").read_text(encoding="utf-8").splitlines()[1:])

        run_cli(m, self.tmp / "s1", cmd, ["--limit-ontologies", "1"])
        self.assertEqual(ids(self.tmp / "s1"), ["t_cons", "t_cons2"])
        run_cli(m, self.tmp / "s2", cmd, ["--ontologies", "w0048"])
        self.assertEqual(ids(self.tmp / "s2"), ["t_ent"])
        res = run_cli(m, self.tmp / "s3", cmd, ["--ontologies", "w9999"])
        self.assertNotEqual(res.returncode, 0)
        self.assertIn("w9999", res.stderr)

    # Spec (v1.1.0, README "Writing a `--cmd` Adapter"): {timeout} is replaced by the --timeout seconds, so an
    # adapter's own time limit is set by the caller.
    def test_timeout_placeholder_carries_the_runner_limit(self) -> None:
        cmd = self._write_adapter(
            "limit", "import sys\nprint(('false' if sys.argv[1] == 'consistency' else 'true') if sys.argv[2] == '7' else 'error')\n"
        )
        out = self.tmp / "out-limit"
        run_cli(self.manifest, out, cmd + " {timeout}", ["--timeout", "7"])
        rows = [ln.split("\t") for ln in (out / "results.tsv").read_text(encoding="utf-8").splitlines()[1:]]
        self.assertEqual([r[8] for r in rows], ["pass", "pass"])

    # Spec (v1.1.0, README "Options"): without --timeout a test has 600 s, and {timeout} says so to the adapter.
    def test_default_time_limit_is_600_seconds(self) -> None:
        cmd = self._write_adapter(
            "limit600", "import sys\nprint(('false' if sys.argv[1] == 'consistency' else 'true') if sys.argv[2] == '600' else 'error')\n"
        )
        out = self.tmp / "out-limit600"
        run_cli(self.manifest, out, cmd + " {timeout}", [])
        rows = [ln.split("\t") for ln in (out / "results.tsv").read_text(encoding="utf-8").splitlines()[1:]]
        self.assertEqual([r[8] for r in rows], ["pass", "pass"])


def load_run_suite():
    spec = importlib.util.spec_from_file_location("run_suite", RUN_SUITE)
    mod = importlib.util.module_from_spec(spec)
    sys.modules["run_suite"] = mod  # dataclasses look the module up by name
    spec.loader.exec_module(mod)
    return mod


class TestRunSuiteDefaults(unittest.TestCase):
    # Spec (v1.1.0, README "Options" and "Changed code"): the runner sets no memory limit of its own unless asked:
    # no address-space cap for --cmd (--mem-mb 0) and, in --reasoner mode, no -Xmx unless --heap is given, so
    # Java's own default heap applies; --jobs stays 4.
    def test_defaults_set_no_memory_limit(self) -> None:
        rs = load_run_suite()
        a = rs.build_parser(pathlib.Path(".")).parse_args(["--manifest", "m.ofn", "--cmd", "x", "--out", "o"])
        self.assertEqual((a.timeout, a.mem_mb, a.heap, a.jobs), (600, 0, None, 4))

    def test_java_gets_a_heap_limit_only_when_asked(self) -> None:
        rs = load_run_suite()
        args = (pathlib.Path("dl-runner.jar"), [], pathlib.Path("m.ofn"), pathlib.Path("p.tsv"), "hermit", 600, 0, 4)
        self.assertFalse(any(t.startswith("-Xmx") for t in rs.owlapi_java_argv(None, *args)))
        self.assertIn("-Xmx8g", rs.owlapi_java_argv("8g", *args))


if __name__ == "__main__":
    unittest.main()
