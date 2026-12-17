package smallscope;

import java.io.BufferedWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardOpenOption;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;
import java.util.concurrent.atomic.AtomicReference;

import org.semanticweb.owlapi.apibinding.OWLManager;
import org.semanticweb.owlapi.io.StringDocumentSource;
import org.semanticweb.owlapi.model.OWLAxiom;
import org.semanticweb.owlapi.model.OWLOntology;
import org.semanticweb.owlapi.model.OWLSubClassOfAxiom;
import org.semanticweb.owlapi.reasoner.InconsistentOntologyException;
import org.semanticweb.owlapi.reasoner.OWLReasoner;
import org.semanticweb.owlapi.reasoner.OWLReasonerFactory;
import org.semanticweb.owlapi.reasoner.SimpleConfiguration;

/**
 * Runs an OWL API reasoner ({@code hermit}, {@code openllet}, or {@code jfact}) over a W3C OWL 2
 * Conformance manifest in this suite (e.g. {@code manifests/gold-counterexample.ofn} or
 * {@code manifests/gold-coverage.ofn}).
 *
 * <pre>
 * java [-Xmx$HEAP] -cp dl-runner.jar smallscope.RunManifest MANIFEST.ofn OUT.tsv REASONER TIMEOUT_SECONDS [PART PARTS]
 * </pre>
 *
 * run-suite starts it with its {@code --timeout} (default 600 s) and, if given, its {@code --heap} (by default none:
 * Java's own default heap); v1.0.0's defaults were 20 s and 1536m.
 * Tests sharing an ontology are evaluated under one per-ontology timeout cap, TIMEOUT_SECONDS.
 * Resumable: test IDs already written in {@code OUT.tsv} are skipped. After a timeout the JVM
 * exits with status 3 so the outer driver starts a fresh JVM.
 */
public final class RunManifest {
    private static final class TestOutcome {
        final String answer;
        final String verdict;
        final long ms;
        final String detail;

        TestOutcome(String answer, String verdict, long ms, String detail) {
            this.answer = answer;
            this.verdict = verdict;
            this.ms = ms;
            this.detail = detail;
        }
    }

    public static void main(String[] args) throws Exception {
        if (args.length < 4) {
            System.err.println("usage: MANIFEST.ofn OUT.tsv REASONER TIMEOUT_SECONDS [PART PARTS]");
            System.exit(2);
        }
        Path manifestPath = Path.of(args[0]);
        Path outPath = Path.of(args[1]);
        String reasonerName = args[2].toLowerCase();
        long timeout = Long.parseLong(args[3]);
        long part = args.length > 5 ? Long.parseLong(args[4]) : 0;
        long parts = args.length > 5 ? Long.parseLong(args[5]) : 1;

        // Validate reasoner name eagerly.
        factory(reasonerName);

        ManifestModel.LoadedManifest loaded = ManifestModel.load(manifestPath);

        // Group entries by (tier, ontologyId) in deterministic order.
        Map<String, List<ManifestModel.TestEntry>> groups = new LinkedHashMap<>();
        for (ManifestModel.TestEntry entry : loaded.entries) {
            groups.computeIfAbsent(entry.tier + "\t" + entry.ontologyId, k -> new ArrayList<>()).add(entry);
        }

        Set<String> done = new HashSet<>();
        if (Files.exists(outPath)) {
            for (String line : Files.readAllLines(outPath, StandardCharsets.UTF_8)) {
                int tab = line.indexOf('\t');
                if (tab > 0) {
                    done.add(line.substring(0, tab));
                }
            }
        }

        ExecutorService pool = Executors.newCachedThreadPool(r -> {
            Thread t = new Thread(r);
            t.setDaemon(true);
            return t;
        });

        long shardTotal = 0;
        for (long idx = 0; idx < groups.size(); idx++) {
            if (idx % parts == part) {
                shardTotal += 1;
            }
        }
        long writtenCount = done.size();
        long runStart = System.nanoTime();
        try (BufferedWriter w = Files.newBufferedWriter(
                outPath, StandardCharsets.UTF_8,
                StandardOpenOption.CREATE, StandardOpenOption.APPEND)) {
            long groupIdx = 0;
            for (List<ManifestModel.TestEntry> group : groups.values()) {
                long idx = groupIdx++;
                if (idx % parts != part) {
                    continue;
                }
                List<ManifestModel.TestEntry> pending = new ArrayList<>();
                for (ManifestModel.TestEntry e : group) {
                    if (!done.contains(e.testId)) {
                        pending.add(e);
                    }
                }
                if (pending.isEmpty()) {
                    continue;
                }

                AtomicReference<OWLReasoner> running = new AtomicReference<>();
                long start = System.nanoTime();
                Future<Map<String, TestOutcome>> future = pool.submit(
                    () -> runGroup(pending, reasonerName, timeout, running));
                Map<String, TestOutcome> outcomes;
                boolean timedOut = false;
                try {
                    outcomes = future.get(timeout, TimeUnit.SECONDS);
                } catch (TimeoutException e) {
                    OWLReasoner r = running.get();
                    if (r != null) {
                        try {
                            r.interrupt();
                        } catch (RuntimeException ignored) {
                            // Some reasoners ignore interrupt; JVM exits with code 3 below.
                        }
                    }
                    future.cancel(true);
                    long ms = (System.nanoTime() - start) / 1_000_000;
                    outcomes = new LinkedHashMap<>();
                    for (ManifestModel.TestEntry entry : pending) {
                        outcomes.put(entry.testId, new TestOutcome("timeout", "timeout", ms, "after " + timeout + " s"));
                    }
                    timedOut = true;
                } catch (ExecutionException e) {
                    long ms = (System.nanoTime() - start) / 1_000_000;
                    String[] classified = classifyFailure(e.getCause());
                    outcomes = new LinkedHashMap<>();
                    for (ManifestModel.TestEntry entry : pending) {
                        outcomes.put(entry.testId, new TestOutcome(classified[0], classified[0], ms, classified[1]));
                    }
                }

                for (ManifestModel.TestEntry entry : pending) {
                    TestOutcome o = outcomes.get(entry.testId);
                    w.write(String.join("\t",
                        entry.testId,
                        entry.tier,
                        entry.ontologyId,
                        entry.classLabel,
                        entry.question,
                        entry.testType,
                        entry.expectedOutcome(),
                        o.answer,
                        o.verdict,
                        entry.evidenceStatus,
                        entry.evidencePath,
                        Long.toString(o.ms),
                        clean(o.detail)
                    ));
                    w.newLine();
                    writtenCount++;
                    if (writtenCount % 1000 == 0) {
                        double elapsed = (System.nanoTime() - runStart) / 1_000_000_000.0;
                        System.err.printf("[run-suite shard %d/%d] progress: %d tests (%.1fs)%n",
                            part, parts, writtenCount, elapsed);
                    }
                }
                w.flush();
                if (timedOut) {
                    System.exit(3);
                }
            }
        }
        pool.shutdownNow();
        System.exit(0);
    }

    private static Map<String, TestOutcome> runGroup(
            List<ManifestModel.TestEntry> group,
            String reasonerName,
            long timeout,
            AtomicReference<OWLReasoner> running) throws Exception {
        Map<String, TestOutcome> out = new LinkedHashMap<>();
        String premiseDoc = group.get(0).premiseOfn;
        OWLOntology premise = OWLManager.createOWLOntologyManager()
            .loadOntologyFromOntologyDocument(new StringDocumentSource(premiseDoc));

        Map<String, Set<OWLAxiom>> conclusionAxioms = new LinkedHashMap<>();
        for (ManifestModel.TestEntry entry : group) {
            if (!entry.isConsistencyQuestion()) {
                OWLOntology conc = OWLManager.createOWLOntologyManager()
                    .loadOntologyFromOntologyDocument(new StringDocumentSource(entry.conclusionOfn));
                Set<OWLAxiom> logical = new HashSet<>(conc.getLogicalAxioms());
                conclusionAxioms.put(entry.testId, logical);
            }
        }

        OWLReasoner r = factory(reasonerName).createReasoner(premise, new SimpleConfiguration(timeout * 1000));
        running.set(r);
        try {
            long t0 = System.nanoTime();
            boolean consistent = r.isConsistent();
            long consMs = (System.nanoTime() - t0) / 1_000_000;

            for (ManifestModel.TestEntry entry : group) {
                if (entry.isConsistencyQuestion()) {
                    String ans = consistent ? "consistent" : "inconsistent";
                    out.put(entry.testId, new TestOutcome(ans, score(entry, ans), consMs, ""));
                    continue;
                }
                if (!consistent) {
                    // Per W3C OWL 2 Conformance §§3.1.2.1-3.1.2.2, entailment tests require a consistent premise.
                    out.put(entry.testId, new TestOutcome("inconsistent", score(entry, "inconsistent"), 0L, ""));
                    continue;
                }
                long q0 = System.nanoTime();
                try {
                    Set<OWLAxiom> axioms = conclusionAxioms.get(entry.testId);
                    boolean pureEntailment = Boolean.getBoolean("runsuite.pureEntailment");
                    boolean entailed;
                    if (axioms.size() == 1) {
                        OWLAxiom ax = axioms.iterator().next();
                        if (!pureEntailment
                                && ax instanceof OWLSubClassOfAxiom sc
                                && sc.getSuperClass().isOWLNothing()) {
                            entailed = !r.isSatisfiable(sc.getSubClass());
                        } else {
                            entailed = r.isEntailed(ax);
                        }
                    } else {
                        entailed = r.isEntailed(axioms);
                    }
                    long qMs = (System.nanoTime() - q0) / 1_000_000;
                    String ans = entailed ? "entailed" : "not_entailed";
                    out.put(entry.testId, new TestOutcome(ans, score(entry, ans), qMs, ""));
                } catch (InconsistentOntologyException e) {
                    long qMs = (System.nanoTime() - q0) / 1_000_000;
                    out.put(entry.testId, new TestOutcome("inconsistent", score(entry, "inconsistent"), qMs, ""));
                } catch (Throwable e) {
                    long qMs = (System.nanoTime() - q0) / 1_000_000;
                    String[] classified = classifyFailure(e);
                    out.put(entry.testId, new TestOutcome(classified[0], classified[0], qMs, classified[1]));
                }
            }
            return out;
        } finally {
            r.dispose();
        }
    }

    private static String score(ManifestModel.TestEntry entry, String answer) {
        if (!entry.isScored()) {
            return "observation";
        }
        return entry.expectedOutcome().equals(answer) ? "pass" : "fail";
    }

    private static String[] classifyFailure(Throwable e) {
        String name = e.getClass().getName();
        String msg = name + ": " + e.getMessage();
        if (msg.length() > 200) {
            msg = msg.substring(0, 200);
        }
        // v1.1.0: the same rule as Scope.isUnsupported: only the reasoner's or the OWL API's own exception
        // type counts; the JDK's java.lang.UnsupportedOperationException and message text are errors.
        if (Scope.isUnsupported(e)) {
            return new String[]{"unsupported", msg};
        }
        return new String[]{"error", msg};
    }

    private static OWLReasonerFactory factory(String name) {
        return switch (name) {
            case "hermit" -> new org.semanticweb.HermiT.ReasonerFactory();
            case "openllet" -> openllet.owlapi.OpenlletReasonerFactory.getInstance();
            case "jfact" -> new uk.ac.manchester.cs.jfact.JFactFactory();
            default -> throw new IllegalArgumentException("unknown reasoner: " + name);
        };
    }

    private static String clean(String s) {
        if (s == null) {
            return "";
        }
        return s.replace('\t', ' ').replace('\r', ' ').replace('\n', ' ');
    }

    private RunManifest() {}
}
