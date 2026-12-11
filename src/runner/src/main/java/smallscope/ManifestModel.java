package smallscope;

import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

import org.semanticweb.owlapi.apibinding.OWLManager;
import org.semanticweb.owlapi.model.AxiomType;
import org.semanticweb.owlapi.model.IRI;
import org.semanticweb.owlapi.model.OWLClassAssertionAxiom;
import org.semanticweb.owlapi.model.OWLDataPropertyAssertionAxiom;
import org.semanticweb.owlapi.model.OWLIndividual;
import org.semanticweb.owlapi.model.OWLNamedIndividual;
import org.semanticweb.owlapi.model.OWLObjectPropertyAssertionAxiom;
import org.semanticweb.owlapi.model.OWLOntology;
import org.semanticweb.owlapi.model.OWLOntologyManager;

/**
 * Loader for W3C OWL 2 Conformance manifests emitted by {@code src/export/export_suite.py}.
 * Parses the manifest through the OWL API and extracts every test case individual together
 * with its W3C test type, embedded Functional-Style Syntax ontologies, and suite metadata.
 */
public final class ManifestModel {
    public static final String TEST_NS = "http://www.w3.org/2007/OWL/testOntology#";
    public static final String SUITE_NS = "http://example.org/owl2dl-suite/schema#";

    public static final String TYPE_CONSISTENCY = "ConsistencyTest";
    public static final String TYPE_INCONSISTENCY = "InconsistencyTest";
    public static final String TYPE_POS_ENTAILMENT = "PositiveEntailmentTest";
    public static final String TYPE_NEG_ENTAILMENT = "NegativeEntailmentTest";
    public static final String TYPE_OBSERVATION = "Observation";

    public static final List<String> QUESTION_ORDER = List.of(
        "consistent",
        "A_sat",
        "B_sat",
        "A_sub_B",
        "B_sub_A",
        "Top_sub_A",
        "Top_sub_B",
        "a_in_A",
        "a_in_B",
        "b_in_A",
        "b_in_B"
    );

    private static final Map<String, Integer> QUESTION_RANK = new HashMap<>();
    static {
        for (int i = 0; i < QUESTION_ORDER.size(); i++) {
            QUESTION_RANK.put(QUESTION_ORDER.get(i), i);
        }
    }

    public static final class TestEntry {
        public final String testId;
        public final String testType;
        public final String tier;
        public final String ontologyId;
        public final String classLabel;
        public final String question;
        public final String premiseOfn;
        public final String conclusionOfn; // non-null for entailment tests & entailment observations
        public final String evidenceStatus;
        public final String evidencePath;
        public final String observedAnswer;
        public final Set<String> normativeSyntaxes;
        public final Set<String> semantics;
        public final Set<String> species;
        public final Set<String> statuses;

        public TestEntry(
                String testId,
                String testType,
                String tier,
                String ontologyId,
                String classLabel,
                String question,
                String premiseOfn,
                String conclusionOfn,
                String evidenceStatus,
                String evidencePath,
                String observedAnswer,
                Set<String> normativeSyntaxes,
                Set<String> semantics,
                Set<String> species,
                Set<String> statuses) {
            this.testId = testId;
            this.testType = testType;
            this.tier = tier;
            this.ontologyId = ontologyId;
            this.classLabel = classLabel;
            this.question = question;
            this.premiseOfn = premiseOfn;
            this.conclusionOfn = conclusionOfn;
            this.evidenceStatus = evidenceStatus;
            this.evidencePath = evidencePath;
            this.observedAnswer = observedAnswer;
            this.normativeSyntaxes = normativeSyntaxes;
            this.semantics = semantics;
            this.species = species;
            this.statuses = statuses;
        }

        public boolean isScored() {
            return !TYPE_OBSERVATION.equals(testType);
        }

        public boolean isConsistencyQuestion() {
            return TYPE_CONSISTENCY.equals(testType)
                || TYPE_INCONSISTENCY.equals(testType)
                || (TYPE_OBSERVATION.equals(testType) && conclusionOfn == null);
        }

        public String expectedOutcome() {
            return switch (testType) {
                case TYPE_CONSISTENCY -> "consistent";
                case TYPE_INCONSISTENCY -> "inconsistent";
                case TYPE_POS_ENTAILMENT -> "entailed";
                case TYPE_NEG_ENTAILMENT -> "not_entailed";
                default -> "-";
            };
        }
    }

    public static final class LoadedManifest {
        public final OWLOntology ontology;
        public final List<TestEntry> entries;

        public LoadedManifest(OWLOntology ontology, List<TestEntry> entries) {
            this.ontology = ontology;
            this.entries = entries;
        }
    }

    public static LoadedManifest load(Path manifestPath) throws Exception {
        OWLOntologyManager manager = OWLManager.createOWLOntologyManager();
        OWLOntology ont = manager.loadOntologyFromOntologyDocument(manifestPath.toFile());
        return new LoadedManifest(ont, extract(ont));
    }

    public static List<TestEntry> extract(OWLOntology ont) {
        Map<IRI, String> types = new HashMap<>();
        for (OWLClassAssertionAxiom ax : ont.getAxioms(AxiomType.CLASS_ASSERTION)) {
            OWLIndividual ind = ax.getIndividual();
            if (!ind.isNamed() || ax.getClassExpression().isAnonymous()) {
                continue;
            }
            IRI clsIri = ax.getClassExpression().asOWLClass().getIRI();
            String cls = clsIri.toString();
            String mapped = null;
            if (cls.equals(TEST_NS + TYPE_CONSISTENCY)) {
                mapped = TYPE_CONSISTENCY;
            } else if (cls.equals(TEST_NS + TYPE_INCONSISTENCY)) {
                mapped = TYPE_INCONSISTENCY;
            } else if (cls.equals(TEST_NS + TYPE_POS_ENTAILMENT)) {
                mapped = TYPE_POS_ENTAILMENT;
            } else if (cls.equals(TEST_NS + TYPE_NEG_ENTAILMENT)) {
                mapped = TYPE_NEG_ENTAILMENT;
            } else if (cls.equals(SUITE_NS + TYPE_OBSERVATION)) {
                mapped = TYPE_OBSERVATION;
            }
            if (mapped != null) {
                types.put(ind.asOWLNamedIndividual().getIRI(), mapped);
            }
        }

        Map<IRI, Map<String, String>> dataProps = new HashMap<>();
        for (OWLDataPropertyAssertionAxiom ax : ont.getAxioms(AxiomType.DATA_PROPERTY_ASSERTION)) {
            if (!ax.getSubject().isNamed() || ax.getProperty().isAnonymous()) {
                continue;
            }
            IRI subj = ax.getSubject().asOWLNamedIndividual().getIRI();
            if (!types.containsKey(subj)) {
                continue;
            }
            String prop = ax.getProperty().asOWLDataProperty().getIRI().toString();
            dataProps.computeIfAbsent(subj, k -> new HashMap<>()).put(prop, ax.getObject().getLiteral());
        }

        Map<IRI, Map<String, Set<String>>> objProps = new HashMap<>();
        for (OWLObjectPropertyAssertionAxiom ax : ont.getAxioms(AxiomType.OBJECT_PROPERTY_ASSERTION)) {
            if (!ax.getSubject().isNamed() || !ax.getObject().isNamed() || ax.getProperty().isAnonymous()) {
                continue;
            }
            IRI subj = ax.getSubject().asOWLNamedIndividual().getIRI();
            if (!types.containsKey(subj)) {
                continue;
            }
            String prop = ax.getProperty().asOWLObjectProperty().getIRI().toString();
            String obj = ax.getObject().asOWLNamedIndividual().getIRI().toString();
            objProps
                .computeIfAbsent(subj, k -> new HashMap<>())
                .computeIfAbsent(prop, k -> new HashSet<>())
                .add(obj);
        }

        List<TestEntry> entries = new ArrayList<>(types.size());
        for (Map.Entry<IRI, String> e : types.entrySet()) {
            IRI subj = e.getKey();
            String testType = e.getValue();
            Map<String, String> dp = dataProps.getOrDefault(subj, Map.of());
            Map<String, Set<String>> op = objProps.getOrDefault(subj, Map.of());

            String id = dp.getOrDefault(TEST_NS + "identifier", subj.getShortForm());
            String premise = dp.get(TEST_NS + "fsPremiseOntology");
            String conclusion = switch (testType) {
                case TYPE_POS_ENTAILMENT -> dp.get(TEST_NS + "fsConclusionOntology");
                case TYPE_NEG_ENTAILMENT -> dp.get(TEST_NS + "fsNonConclusionOntology");
                case TYPE_OBSERVATION -> dp.get(SUITE_NS + "fsQueryOntology");
                default -> null;
            };
            entries.add(new TestEntry(
                id,
                testType,
                dp.getOrDefault(SUITE_NS + "tier", ""),
                dp.getOrDefault(SUITE_NS + "ontologyId", ""),
                dp.getOrDefault(SUITE_NS + "classLabel", ""),
                dp.getOrDefault(SUITE_NS + "question", ""),
                premise,
                conclusion,
                dp.getOrDefault(SUITE_NS + "evidenceStatus", ""),
                dp.getOrDefault(SUITE_NS + "evidencePath", "-"),
                dp.getOrDefault(SUITE_NS + "observedAnswer", ""),
                op.getOrDefault(TEST_NS + "normativeSyntax", Set.of()),
                op.getOrDefault(TEST_NS + "semantics", Set.of()),
                op.getOrDefault(TEST_NS + "species", Set.of()),
                op.getOrDefault(TEST_NS + "status", Set.of())
            ));
        }

        entries.sort(Comparator
            .comparing((TestEntry t) -> t.tier)
            .thenComparing(t -> t.ontologyId)
            .thenComparingInt(t -> QUESTION_RANK.getOrDefault(t.question, 999))
            .thenComparing(t -> t.testId));
        return entries;
    }

    private ManifestModel() {}
}
