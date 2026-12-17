// Converts W3C RDF/XML test ontologies into OWL 2 Functional-Style Syntax with the OWL API 4.1.3.
// Usage: java -cp <owlapi jars> Convert.java FILE.rdf...
// For each FILE.rdf writes FILE.rdf.owlapi.ofn and prints one line: FILE <tab> ok|error <tab> unparsed-triple count
// <tab> detail. Unparsed triples are RDF the parser could not map to OWL 2 axioms; a case with any is reported, not run.
import java.io.File;
import java.util.concurrent.locks.ReentrantReadWriteLock;
import org.semanticweb.owlapi.formats.FunctionalSyntaxDocumentFormat;
import org.semanticweb.owlapi.functional.renderer.FunctionalSyntaxStorer;
import org.semanticweb.owlapi.io.FileDocumentTarget;
import uk.ac.manchester.cs.owl.owlapi.OWLDataFactoryImpl;
import uk.ac.manchester.cs.owl.owlapi.OWLOntologyFactoryImpl;
import uk.ac.manchester.cs.owl.owlapi.OWLOntologyManagerImpl;
import uk.ac.manchester.cs.owl.owlapi.concurrent.NonConcurrentOWLOntologyBuilder;
import org.semanticweb.owlapi.io.FileDocumentSource;
import org.semanticweb.owlapi.io.OWLOntologyLoaderMetaData;
import org.semanticweb.owlapi.io.RDFParserMetaData;
import org.semanticweb.owlapi.model.OWLDocumentFormat;
import org.semanticweb.owlapi.model.OWLOntology;
import org.semanticweb.owlapi.model.OWLOntologyLoaderConfiguration;
import org.semanticweb.owlapi.model.OWLOntologyManager;
import org.semanticweb.owlapi.rdf.rdfxml.parser.RDFXMLParser;

public class Convert {
    public static void main(String[] args) throws Exception {
        for (String path : args) {
            // OWLManager's Guice 4.0 injector fails on Java 23, so the manager is built by hand.
            OWLOntologyManager m = new OWLOntologyManagerImpl(new OWLDataFactoryImpl(), new ReentrantReadWriteLock());
            m.getOntologyFactories().add(new OWLOntologyFactoryImpl(new NonConcurrentOWLOntologyBuilder(
                    id -> new uk.ac.manchester.cs.owl.owlapi.OWLOntologyImpl(m, id))));
            try {
                OWLOntology o = m.createOntology();
                OWLDocumentFormat fmt = new RDFXMLParser().parse(new FileDocumentSource(new File(path)), o,
                        new OWLOntologyLoaderConfiguration());
                int unparsed = -1;
                String detail = "";
                {
                    OWLOntologyLoaderMetaData md = fmt.getOntologyLoaderMetaData();
                    if (md instanceof RDFParserMetaData) {
                        RDFParserMetaData rmd = (RDFParserMetaData) md;
                        unparsed = rmd.getUnparsedTriples().size();
                        StringBuilder sb = new StringBuilder();
                        rmd.getUnparsedTriples().forEach(t -> sb.append(t.toString().replace('\t', ' ').replace('\n', ' ')).append(" ; "));
                        detail = sb.toString();
                    }
                }
                new FunctionalSyntaxStorer().storeOntology(o, new FileDocumentTarget(new File(path + ".owlapi.ofn")),
                        new FunctionalSyntaxDocumentFormat());
                System.out.println(path + "\tok\t" + unparsed + "\t" + detail);
            } catch (Throwable e) {
                System.out.println(path + "\terror\t-1\t" + e.toString().replace('\n', ' ').replace('\t', ' '));
            }
        }
    }
}
