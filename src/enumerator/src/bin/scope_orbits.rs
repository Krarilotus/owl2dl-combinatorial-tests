//! The size of every case's symmetry class: how many distinct ontologies of the unreduced
//! scope the case stands for (`smallscope::scope` keeps only the least of its renamings).
//! A generator that draws ontologies of the scope uniformly draws a case with probability
//! proportional to this number, so the paper's random-sampling baseline weights by it.
//!
//! ```text
//! cargo run --release --locked --bin scope_orbits -- --scope 4,4,4 > orbits.tsv
//! ```
//!
//! One line per case, in the enumerator's order: `index<TAB>axioms<TAB>orbit`.

use std::io::Write as _;

use smallscope::scope::{self, Scope};

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let mut args = std::env::args().skip(1);
    let mut spec = String::from("3,3");
    while let Some(arg) = args.next() {
        match arg.as_str() {
            "--scope" => spec = args.next().ok_or("--scope a,b,..")?,
            other => return Err(format!("unknown argument {other}").into()),
        }
    }
    let scope = Scope::parse(&spec)?;
    let t = scope.tables();
    let syms = scope::symmetries();
    let stdout = std::io::stdout();
    let mut out = std::io::BufWriter::new(stdout.lock());
    let mut images: Vec<Vec<u32>> = Vec::with_capacity(syms.len());
    for case in scope::cases(&scope, &t) {
        images.clear();
        for s in &syms {
            let mut image: Vec<u32> = case.axioms.iter().map(|&a| s.axiom(&t, a)).collect();
            image.sort_unstable();
            images.push(image);
        }
        images.sort_unstable();
        images.dedup();
        writeln!(
            out,
            "{}\t{}\t{}",
            case.index,
            case.axioms.len(),
            images.len()
        )?;
    }
    out.flush()?;
    Ok(())
}
