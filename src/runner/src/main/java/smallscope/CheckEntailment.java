package smallscope;

import java.nio.file.Path;
import java.util.HashSet;
import java.util.Set;

import org.semanticweb.owlapi.apibinding.OWLManager;
import org.semanticweb.owlapi.model.OWLAxiom;
import org.semanticweb.owlapi.model.OWLOntology;
import org.semanticweb.owlapi.reasoner.OWLReasoner;
import org.semanticweb.owlapi.reasoner.OWLReasonerFactory;
import org.semanticweb.owlapi.reasoner.SimpleConfiguration;

/**
 * Single-pair OWL 2 DL entailment checker following the `--cmd` protocol of `run-suite`.
 *
 * <pre>
 * java -Xmx1536m -cp dl-runner.jar smallscope.CheckEntailment REASONER PREMISE.ofn CONCLUSION.ofn [TIMEOUT_S]
 * </pre>
 *
 * Prints {@code inconsistent} if PREMISE is inconsistent, else {@code true} if PREMISE entails
 * CONCLUSION and {@code false} otherwise.
 */
public final class CheckEntailment {
    public static void main(String[] args) throws Exception {
        if (args.length < 3) {
            System.err.println("usage: REASONER PREMISE.ofn CONCLUSION.ofn [TIMEOUT_S]");
            System.exit(2);
        }
        String name = args[0].toLowerCase();
        Path premisePath = Path.of(args[1]);
        Path conclusionPath = Path.of(args[2]);
        long timeout = args.length > 3 ? Long.parseLong(args[3]) : 20L;

        OWLOntology premise = OWLManager.createOWLOntologyManager()
            .loadOntologyFromOntologyDocument(premisePath.toFile());
        OWLOntology conclusion = OWLManager.createOWLOntologyManager()
            .loadOntologyFromOntologyDocument(conclusionPath.toFile());
        Set<OWLAxiom> logical = new HashSet<>(conclusion.getLogicalAxioms());

        OWLReasonerFactory factory = switch (name) {
            case "hermit" -> new org.semanticweb.HermiT.ReasonerFactory();
            case "openllet" -> openllet.owlapi.OpenlletReasonerFactory.getInstance();
            case "jfact" -> new uk.ac.manchester.cs.jfact.JFactFactory();
            default -> throw new IllegalArgumentException("unknown reasoner: " + name);
        };
        OWLReasoner r = factory.createReasoner(premise, new SimpleConfiguration(timeout * 1000));
        try {
            if (!r.isConsistent()) {
                System.out.println("inconsistent");
                return;
            }
            boolean entailed = logical.size() == 1
                ? r.isEntailed(logical.iterator().next())
                : r.isEntailed(logical);
            System.out.println(entailed ? "true" : "false");
        } finally {
            r.dispose();
        }
    }

    private CheckEntailment() {}
}
