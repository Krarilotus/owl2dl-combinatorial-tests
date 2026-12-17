//! Compares two markings of composite object properties over the complete tier's scope (`4,4,4`):
//! the released one, which also marks the inverses of `owl:topObjectProperty` (U) and
//! `owl:bottomObjectProperty` as composite, and SS §11.1's list as written (U and the empty property only).
//! Datatype and hierarchy checks are the released ones for both.
//!
//! Run by `tools/simple-role-marking/run.sh`, as `examples/simple_marking.rs` of a copy of `src/enumerator`
//! patched with `scope-marking.patch`. Writes `OUT/counts.tsv` (per number of axioms) and `OUT/differing.tsv`
//! (each representative only one marking admits: its number, number of axioms, orbit size, whether every image
//! is judged the same way, the two verdicts, the ontology in Functional-Style Syntax).

use std::io::Write as _;

use smallscope::scope::{self, Case, Scope, Symmetry, Tables};

const RELEASED: u8 = 0b1111_0000; // slots 4-7: U, U⁻, ⊥, ⊥⁻
const LITERAL: u8 = 0b0101_0000; // slots 4 and 6: U, ⊥

/// Every `k`-subset of the axioms (ascending, in lexicographic order) whose sizes add up to at most `total`.
fn subsets(size: &[u32], k: usize, total: u32, from: usize, chosen: &mut Vec<u32>, f: &mut dyn FnMut(&[u32])) {
    if chosen.len() == k {
        f(chosen);
        return;
    }
    let used: u32 = chosen.iter().map(|&a| size[a as usize]).sum();
    let rest = (k - chosen.len()) as u32;
    for a in from..size.len() {
        // Sizes ascend: if `a` and `rest - 1` more of at least its size don't fit, nothing later does.
        if used + size[a] * rest > total {
            break;
        }
        chosen.push(a as u32);
        subsets(size, k, total, a + 1, chosen, f);
        chosen.pop();
    }
}

fn image(t: &Tables, s: Symmetry, axioms: &[u32]) -> Vec<u32> {
    let mut v: Vec<u32> = axioms.iter().map(|&a| s.axiom(t, a)).collect();
    v.sort_unstable();
    v
}

#[derive(Default)]
struct Counts {
    candidates: u64,
    released_all: u64,
    literal_all: u64,
    released_reps: u64,
    literal_reps: u64,
    literal_only_all: u64,
    released_only_all: u64,
    literal_only_reps: u64,
    released_only_reps: u64,
    released_rep_orbit_sum: u64,
    literal_rep_orbit_sum: u64,
    differing_rep_orbit_sum: u64,
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let out = std::env::args().nth(1).ok_or("usage: simple_marking OUT_DIR")?;
    let scope = Scope::parse("4,4,4")?;
    let t = scope.tables();
    let syms = scope::symmetries();
    let started = std::time::Instant::now();
    let ks: Vec<(usize, u32)> = scope
        .max_total
        .iter()
        .enumerate()
        .filter(|&(k, &total)| total > k as u32)
        .map(|(k, &total)| (k + 1, total))
        .collect();
    let results: Vec<(usize, Counts, Vec<(Vec<u32>, usize, bool, bool, bool)>)> = std::thread::scope(|sc| {
        let handles: Vec<_> = ks
            .iter()
            .map(|&(k, total)| {
                let (t, syms) = (&t, &syms);
                sc.spawn(move || {
                    let mut c = Counts::default();
                    let mut diff = Vec::new();
                    let mut visit = |axioms: &[u32]| {
                        c.candidates += 1;
                        let rel = scope::within_dl_marking(t, axioms, RELEASED);
                        let lit = scope::within_dl_marking(t, axioms, LITERAL);
                        c.released_all += rel as u64;
                        c.literal_all += lit as u64;
                        c.literal_only_all += (lit && !rel) as u64;
                        c.released_only_all += (rel && !lit) as u64;
                        // The representative is the least of the 32 images (the released `least`).
                        if syms[1..].iter().any(|&s| image(t, s, axioms).as_slice() < axioms) {
                            return;
                        }
                        let mut orbit: Vec<Vec<u32>> = syms.iter().map(|&s| image(t, s, axioms)).collect();
                        orbit.sort_unstable();
                        orbit.dedup();
                        if rel {
                            c.released_reps += 1;
                            c.released_rep_orbit_sum += orbit.len() as u64;
                        }
                        if lit {
                            c.literal_reps += 1;
                            c.literal_rep_orbit_sum += orbit.len() as u64;
                        }
                        if rel != lit {
                            c.literal_only_reps += (lit && !rel) as u64;
                            c.released_only_reps += (rel && !lit) as u64;
                            c.differing_rep_orbit_sum += orbit.len() as u64;
                            let same = orbit.iter().all(|im| {
                                scope::within_dl_marking(t, im, RELEASED) == rel
                                    && scope::within_dl_marking(t, im, LITERAL) == lit
                            });
                            diff.push((axioms.to_vec(), orbit.len(), same, rel, lit));
                        }
                    };
                    subsets(&t.axiom_size, k, total, 0, &mut Vec::with_capacity(k), &mut visit);
                    eprintln!("{k} axioms: done after {:.1} s", started.elapsed().as_secs_f64());
                    (k, c, diff)
                })
            })
            .collect();
        handles.into_iter().map(|h| h.join().expect("worker")).collect()
    });

    std::fs::create_dir_all(&out)?;
    let mut counts = std::io::BufWriter::new(std::fs::File::create(format!("{out}/counts.tsv"))?);
    writeln!(
        counts,
        "k\tcandidates\treleased_all\tliteral_all\treleased_reps\tliteral_reps\tliteral_only_all\treleased_only_all\tliteral_only_reps\treleased_only_reps\treleased_rep_orbit_sum\tliteral_rep_orbit_sum\tdiffering_rep_orbit_sum"
    )?;
    let (u, names) = scope::universe();
    let mut listing = std::io::BufWriter::new(std::fs::File::create(format!("{out}/differing.tsv"))?);
    writeln!(listing, "n\tk\torbit\tall_images_same\treleased\tliteral\tdocument")?;
    let mut n = 0u64;
    for (k, c, diff) in &results {
        writeln!(
            counts,
            "{k}\t{}\t{}\t{}\t{}\t{}\t{}\t{}\t{}\t{}\t{}\t{}\t{}",
            c.candidates,
            c.released_all,
            c.literal_all,
            c.released_reps,
            c.literal_reps,
            c.literal_only_all,
            c.released_only_all,
            c.literal_only_reps,
            c.released_only_reps,
            c.released_rep_orbit_sum,
            c.literal_rep_orbit_sum,
            c.differing_rep_orbit_sum
        )?;
        for (axioms, orbit, same, rel, lit) in diff {
            let o = u.ontology(&t, &Case { index: n, axioms: axioms.clone() });
            writeln!(listing, "{n}\t{k}\t{orbit}\t{same}\t{rel}\t{lit}\t{}", scope::document(&o, n, &names))?;
            n += 1;
        }
    }
    counts.flush()?;
    listing.flush()?;
    eprintln!("{n} representatives differ; {:.1} s in all", started.elapsed().as_secs_f64());
    Ok(())
}
