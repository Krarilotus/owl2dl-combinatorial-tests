//! Diagnostic for v1.0.0. Run in src/enumerator as examples/retained.rs.
//! Counts feature triples in the generated and exported sets on the same indexing.
//! The manifest parser is deliberately specific to the released serialisation.
use smallscope::scope::{self, Covering, Feature};
use std::collections::{BTreeMap, BTreeSet};
use std::io::{BufRead, BufReader};
use std::fs::File;

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let tables = Covering::tables();
    let generated = scope::covering(&tables, Covering::campaign(3));
    let (u, names) = scope::universe();
    let mut generated_text = BTreeMap::new();
    let mut masks = BTreeMap::new();
    for case in &generated.cases {
        let doc = scope::document(&u.ontology(&tables,case), case.index, &names);
        assert!(generated_text.insert(case.index, doc).is_none());
        let mask = case.axioms.iter().fold(0u128, |bits, &a| bits | tables.axiom_features(a));
        masks.insert(case.index,mask);
    }
    let mut input_sets = Vec::new();
    let mut exports = BTreeSet::new();
    for file in ["gold-coverage.ofn","observations.ofn"] {
        let mut ids = BTreeSet::new();
        let mut n = 0;
        for line in BufReader::new(File::open(format!("../../manifests/{file}"))?).lines() {
            let line = line?;
            let Some(s) = line.trim_start().strip_prefix("DataPropertyAssertion(test:fsPremiseOntology :cov-c") else { continue };
            let (test, rest) = s.split_once(" \"").unwrap();
            let id: u64 = test.split_once('-').unwrap().0.parse()?;
            let text = rest.strip_suffix("\"^^xsd:string)").unwrap().replace("\\\"","\"");
            assert_eq!(generated_text.get(&id),Some(&text),"premise mismatch c{id:04}");
            assert!(exports.insert(test.to_string()),"duplicate exported question");
            ids.insert(id);
            n += 1;
        }
        println!("{file}: {n} questions, {} input ids",ids.len());
        input_sets.push(ids);
    }
    let all: BTreeSet<_> = masks.keys().copied().collect();
    let scored = &input_sets[0];
    assert_eq!(&all,&(scored | &input_sets[1]));
    println!("unscored inputs {:?}",all.difference(scored).collect::<Vec<_>>());
    let mut counts = BTreeMap::new();
    for (&id, mask) in &masks {
        let features = Feature::all().filter(|f| f.bit() & mask != 0).collect::<Vec<_>>();
        for (i,&a) in features.iter().enumerate() {
            for (j,&b) in features.iter().enumerate().skip(i+1) {
                for &c in features.iter().skip(j+1) {
                    let row = counts.entry([a.name(),b.name(),c.name()]).or_insert((BTreeSet::new(),0usize));
                    row.0.insert(id);
                    if scored.contains(&id) { row.1 += 1; }
                }
            }
        }
    }
    assert_eq!(counts.len(), generated.covered);
    assert_eq!(counts.len(),47905);
    let mut lost = 0;
    for (triple,(ids,covered)) in &counts {
        if *covered == 0 {
            println!("missing\t{}\t{ids:?}",triple.join("\t"));
            lost += 1;
        }
    }
    println!("generated {} triples, retained {}, missing {lost}",counts.len(),counts.len()-lost);
    Ok(())
}
