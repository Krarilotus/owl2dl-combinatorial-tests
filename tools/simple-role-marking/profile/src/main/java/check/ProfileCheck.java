package check;

import java.io.BufferedReader;
import java.io.FileInputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.zip.GZIPInputStream;

import org.semanticweb.owlapi.apibinding.OWLManager;
import org.semanticweb.owlapi.io.StringDocumentSource;
import org.semanticweb.owlapi.model.OWLOntology;
import org.semanticweb.owlapi.model.OWLOntologyManager;
import org.semanticweb.owlapi.profiles.OWL2DLProfile;
import org.semanticweb.owlapi.profiles.OWLProfileReport;
import org.semanticweb.owlapi.profiles.OWLProfileViolation;

/**
 * The OWL API's OWL 2 DL profile check (OWL2DLProfile) on a list of ontologies in
 * Functional-Style Syntax. No reasoner is run.
 *
 * Usage: ProfileCheck SET FILE DOC_COLUMN OUT_TSV SUMMARY_TXT
 * FILE is a TSV (gzip if it ends in .gz) whose first column is an id; a header line starting with
 * "n\t" is skipped; DOC_COLUMN is the 0-based column of the document (the last column).
 */
public final class ProfileCheck {
    public static void main(String[] args) throws Exception {
        String set = args[0];
        String file = args[1];
        int docColumn = Integer.parseInt(args[2]);
        Map<String, Integer> byViolation = new TreeMap<>();
        Map<String, Integer> byViolationSet = new TreeMap<>();
        int total = 0, inProfile = 0, notInProfile = 0, parseErrors = 0;
        InputStream raw = new FileInputStream(file);
        if (file.endsWith(".gz")) {
            raw = new GZIPInputStream(raw);
        }
        try (BufferedReader in = new BufferedReader(new InputStreamReader(raw, StandardCharsets.UTF_8));
             PrintWriter out = new PrintWriter(args[3], StandardCharsets.UTF_8)) {
            out.println("set\tid\tin_profile\tviolation_types\tfirst_violation");
            String line;
            while ((line = in.readLine()) != null) {
                if (line.startsWith("n\t") || line.isBlank()) {
                    continue;
                }
                String[] cols = line.split("\t", docColumn + 1);
                String id = cols[0];
                String doc = cols[docColumn];
                total++;
                OWLOntologyManager m = OWLManager.createOWLOntologyManager();
                OWLOntology o;
                try {
                    o = m.loadOntologyFromOntologyDocument(new StringDocumentSource(doc));
                } catch (Exception e) {
                    parseErrors++;
                    out.println(set + "\t" + id + "\tparse-error\t\t" + clean(e.toString()));
                    continue;
                }
                OWLProfileReport report = new OWL2DLProfile().checkOntology(o);
                List<OWLProfileViolation> violations = report.getViolations();
                if (report.isInProfile()) {
                    inProfile++;
                    out.println(set + "\t" + id + "\ttrue\t\t");
                } else {
                    notInProfile++;
                    TreeSet<String> types = new TreeSet<>();
                    for (OWLProfileViolation v : violations) {
                        types.add(v.getClass().getSimpleName());
                    }
                    for (String t : types) {
                        byViolation.merge(t, 1, Integer::sum);
                    }
                    byViolationSet.merge(String.join("+", types), 1, Integer::sum);
                    out.println(set + "\t" + id + "\tfalse\t" + String.join("+", types) + "\t"
                            + clean(violations.isEmpty() ? "" : violations.get(0).toString()));
                }
            }
        }
        try (PrintWriter s = new PrintWriter(args[4], StandardCharsets.UTF_8)) {
            s.println("set " + set + ": " + total + " ontologies, " + inProfile + " in the OWL 2 DL profile, "
                    + notInProfile + " not, " + parseErrors + " parse errors");
            s.println("ontologies with each violation type:");
            byViolation.forEach((k, v) -> s.println("  " + v + "\t" + k));
            s.println("ontologies by their set of violation types:");
            byViolationSet.forEach((k, v) -> s.println("  " + v + "\t" + k));
            s.println("OWL API: " + OWLManager.class.getPackage().getImplementationVersion());
        }
    }

    private static String clean(String text) {
        String t = text.replace('\t', ' ').replace('\n', ' ').replace('\r', ' ');
        return t.length() > 400 ? t.substring(0, 400) : t;
    }
}
