//! What the enumerator shares with a random ontology generator: its deterministic random
//! source (the feature-coverage sets draw from it) and the names a caller interns.

/// A deterministic random source (SplitMix64).
#[derive(Debug, Clone)]
pub struct Rng(u64);

impl Rng {
    pub fn new(seed: u64) -> Self {
        Self(seed)
    }

    /// A number below `n` (0 for `n` = 0).
    pub fn below(&mut self, n: u64) -> u64 {
        self.0 = self.0.wrapping_add(0x9E37_79B9_7F4A_7C15);
        let mut z = self.0;
        z = (z ^ (z >> 30)).wrapping_mul(0xBF58_476D_1CE4_E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D0_49BB_1331_11EB);
        (z ^ (z >> 31)) % n.max(1)
    }
}

/// What the caller interns for a signature.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Name {
    Iri(String),
    /// An `xsd:integer` literal.
    Integer(i64),
}
