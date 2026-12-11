package smallscope;

import java.io.BufferedWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import org.semanticweb.owlapi.apibinding.OWLManager;
import org.semanticweb.owlapi.io.StringDocumentSource;
import org.semanticweb.owlapi.model.OWLOntology;
import org.semanticweb.owlapi.profiles.OWL2DLProfile;
import org.semanticweb.owlapi.profiles.OWLProfileReport;
import org.semanticweb.owlapi.profiles.OWLProfileViolation;

/**
 * Validates exported W3C OWL 2 Conformance manifests, every embedded premise ontology, and
 * every embedded conclusion/non-conclusion/query ontology with the OWL API parser and
 * {@link OWL2DLProfile}.
 *
 * <pre>
 * java -Xmx1536m -cp dl-runner.jar smallscope.ValidateManifest OUT_DIR MANIFEST1.ofn [MANIFEST2.ofn ...]
 * </pre>
 */
public final class ValidateManifest {
    public static void main(String[] args) throws Exception {
        if (args.length < 2) {
            System.err.println("usage: OUT_DIR MANIFEST1.ofn [MANIFEST2.ofn ...]");
            System.exit(2);
        }
        Path outDir = Path.of(args[0]);
        Files.createDirectories(outDir);

        OWL2DLProfile dlProfile = new OWL2DLProfile();

        int manifestsChecked = 0;
        int manifestParseErrors = 0;
        int manifestDlViolations = 0;
        int metadataErrors = 0;
        int evidencePathErrors = 0;
        int totalEntries = 0;

        // Deduplicated premises by (tier, ontologyId) and conclusions by document text
        Map<String, ManifestModel.TestEntry> premises = new LinkedHashMap<>();
        Map<String, String> conclusions = new LinkedHashMap<>();

        List<String> summaryLines = new java.util.ArrayList<>();
        summaryLines.add("scope\tmetric\tvalue");

        try (BufferedWriter excWriter = Files.newBufferedWriter(
                outDir.resolve("profile-exceptions.tsv"), StandardCharsets.UTF_8);
             BufferedWriter errWriter = Files.newBufferedWriter(
                outDir.resolve("parse-errors.tsv"), StandardCharsets.UTF_8)) {
            excWriter.write("kind\ttier\tontology_id\tclass_label\tviolation_type\tmessage\n");
            errWriter.write("kind\tid\tmessage\n");

            for (int i = 1; i < args.length; i++) {
                Path manifestPath = Path.of(args[i]);
                manifestsChecked++;
                ManifestModel.LoadedManifest loaded;
                try {
                    loaded = ManifestModel.load(manifestPath);
                } catch (Exception e) {
                    manifestParseErrors++;
                    errWriter.write("manifest\t" + manifestPath + "\t" + clean(e.toString()) + "\n");
                    continue;
                }

                OWLProfileReport mReport = dlProfile.checkOntology(loaded.ontology);
                if (!mReport.isInProfile()) {
                    manifestDlViolations++;
                    for (OWLProfileViolation v : mReport.getViolations()) {
                        excWriter.write(String.join("\t",
                            "manifest", "-", manifestPath.getFileName().toString(), "-",
                            v.getClass().getSimpleName(), clean(v.toString())) + "\n");
                    }
                }
                summaryLines.add("manifest:" + manifestPath.getFileName() + "\tentries\t" + loaded.entries.size());
                summaryLines.add("manifest:" + manifestPath.getFileName() + "\tin_owl2dl\t" + mReport.isInProfile());

                for (ManifestModel.TestEntry entry : loaded.entries) {
                    totalEntries++;
                    if (entry.premiseOfn == null || entry.premiseOfn.isBlank()) {
                        metadataErrors++;
                        errWriter.write("metadata\t" + entry.testId + "\tmissing fsPremiseOntology\n");
                        continue;
                    }
                    if (!entry.normativeSyntaxes.contains(ManifestModel.TEST_NS + "FUNCTIONAL")
                            || !entry.semantics.contains(ManifestModel.TEST_NS + "DIRECT")
                            || !entry.species.contains(ManifestModel.TEST_NS + "DL")) {
                        metadataErrors++;
                        errWriter.write("metadata\t" + entry.testId
                            + "\tmissing required W3C syntax/semantics/species assertion\n");
                    }
                    if ((ManifestModel.TYPE_POS_ENTAILMENT.equals(entry.testType)
                            || ManifestModel.TYPE_NEG_ENTAILMENT.equals(entry.testType))
                            && (entry.conclusionOfn == null || entry.conclusionOfn.isBlank())) {
                        metadataErrors++;
                        errWriter.write("metadata\t" + entry.testId + "\tmissing conclusion/nonConclusion ontology\n");
                    }
                    if (entry.isScored() && entry.evidencePath != null && !entry.evidencePath.startsWith("STUB/")) {
                        if (entry.evidencePath.startsWith("/") || entry.evidencePath.contains(":")) {
                            evidencePathErrors++;
                            errWriter.write("evidence\t" + entry.testId + "\tnon-relative evidencePath: "
                                + clean(entry.evidencePath) + "\n");
                        } else {
                            Path exportRoot = manifestPath.toAbsolutePath().getParent().getParent();
                            Path evFile = exportRoot.resolve(entry.evidencePath);
                            if (!Files.isRegularFile(evFile) || Files.size(evFile) == 0L) {
                                evidencePathErrors++;
                                errWriter.write("evidence\t" + entry.testId + "\tmissing or empty evidence file: "
                                    + clean(evFile.toString()) + "\n");
                            }
                            if (entry.evidencePath.endsWith(".out")) {
                                Path pFile = exportRoot.resolve(
                                    entry.evidencePath.substring(0, entry.evidencePath.length() - 4) + ".p");
                                if (!Files.isRegularFile(pFile) || Files.size(pFile) == 0L) {
                                    evidencePathErrors++;
                                    errWriter.write("evidence\t" + entry.testId + "\tmissing or empty problem file: "
                                        + clean(pFile.toString()) + "\n");
                                }
                            }
                        }
                    }
                    String pKey = entry.tier + "\t" + entry.ontologyId;
                    premises.putIfAbsent(pKey, entry);
                    if (entry.conclusionOfn != null && !entry.conclusionOfn.isBlank()) {
                        conclusions.putIfAbsent(entry.conclusionOfn, entry.question);
                    }
                }
            }

            int premisesParsed = 0;
            int premiseParseErrors = 0;
            int premisesInDl = 0;
            int premisesNotInDl = 0;

            for (ManifestModel.TestEntry entry : premises.values()) {
                OWLOntology ont;
                try {
                    ont = OWLManager.createOWLOntologyManager()
                        .loadOntologyFromOntologyDocument(new StringDocumentSource(entry.premiseOfn));
                    premisesParsed++;
                } catch (Exception e) {
                    premiseParseErrors++;
                    errWriter.write("premise\t" + entry.tier + ":" + entry.ontologyId + "\t"
                        + clean(e.toString()) + "\n");
                    continue;
                }
                OWLProfileReport report = dlProfile.checkOntology(ont);
                if (report.isInProfile()) {
                    premisesInDl++;
                } else {
                    premisesNotInDl++;
                    for (OWLProfileViolation v : report.getViolations()) {
                        excWriter.write(String.join("\t",
                            "premise", entry.tier, entry.ontologyId, entry.classLabel,
                            v.getClass().getSimpleName(), clean(v.toString())) + "\n");
                    }
                }
            }

            int conclusionsParsed = 0;
            int conclusionParseErrors = 0;
            int conclusionsInDl = 0;
            int conclusionsNotInDl = 0;

            for (Map.Entry<String, String> c : conclusions.entrySet()) {
                OWLOntology ont;
                try {
                    ont = OWLManager.createOWLOntologyManager()
                        .loadOntologyFromOntologyDocument(new StringDocumentSource(c.getKey()));
                    conclusionsParsed++;
                } catch (Exception e) {
                    conclusionParseErrors++;
                    errWriter.write("conclusion\t" + c.getValue() + "\t" + clean(e.toString()) + "\n");
                    continue;
                }
                OWLProfileReport report = dlProfile.checkOntology(ont);
                if (report.isInProfile()) {
                    conclusionsInDl++;
                } else {
                    conclusionsNotInDl++;
                    for (OWLProfileViolation v : report.getViolations()) {
                        excWriter.write(String.join("\t",
                            "conclusion", "-", c.getValue(), "-",
                            v.getClass().getSimpleName(), clean(v.toString())) + "\n");
                    }
                }
            }

            summaryLines.add("totals\tmanifests_checked\t" + manifestsChecked);
            summaryLines.add("totals\tmanifest_parse_errors\t" + manifestParseErrors);
            summaryLines.add("totals\tmanifest_dl_violations\t" + manifestDlViolations);
            summaryLines.add("totals\tmetadata_errors\t" + metadataErrors);
            summaryLines.add("totals\tevidence_path_errors\t" + evidencePathErrors);
            summaryLines.add("totals\ttotal_entries\t" + totalEntries);
            summaryLines.add("totals\tunique_premises\t" + premises.size());
            summaryLines.add("totals\tpremises_parsed\t" + premisesParsed);
            summaryLines.add("totals\tpremise_parse_errors\t" + premiseParseErrors);
            summaryLines.add("totals\tpremises_in_owl2dl\t" + premisesInDl);
            summaryLines.add("totals\tpremises_not_in_owl2dl\t" + premisesNotInDl);
            summaryLines.add("totals\tunique_conclusions\t" + conclusions.size());
            summaryLines.add("totals\tconclusions_parsed\t" + conclusionsParsed);
            summaryLines.add("totals\tconclusion_parse_errors\t" + conclusionParseErrors);
            summaryLines.add("totals\tconclusions_in_owl2dl\t" + conclusionsInDl);
            summaryLines.add("totals\tconclusions_not_in_owl2dl\t" + conclusionsNotInDl);

            Files.write(outDir.resolve("validation-summary.tsv"), summaryLines, StandardCharsets.UTF_8);

            System.out.printf(
                "Validated %d manifests (%d entries): parse errors = %d (manifests=%d, premises=%d, conclusions=%d), "
                    + "metadata errors = %d; OWL 2 DL premises = %d/%d (exceptions = %d); "
                    + "OWL 2 DL conclusions = %d/%d%n",
                manifestsChecked, totalEntries,
                manifestParseErrors + premiseParseErrors + conclusionParseErrors,
                manifestParseErrors, premiseParseErrors, conclusionParseErrors,
                metadataErrors,
                premisesInDl, premises.size(), premisesNotInDl,
                conclusionsInDl, conclusions.size()
            );

            if (manifestParseErrors > 0 || premiseParseErrors > 0
                    || conclusionParseErrors > 0 || metadataErrors > 0 || evidencePathErrors > 0) {
                System.exit(1);
            }
        }
    }

    private static String clean(String s) {
        if (s == null) {
            return "";
        }
        String t = s.replace('\t', ' ').replace('\r', ' ').replace('\n', ' ');
        return t.length() > 300 ? t.substring(0, 300) : t;
    }

    private ValidateManifest() {}
}
