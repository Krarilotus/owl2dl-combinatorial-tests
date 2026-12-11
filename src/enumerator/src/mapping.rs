//! An ontology in the structural model: its interned expressions and its axioms. (Of a
//! reader of the OWL 2 RDF mapping, the part the enumerator builds its ontologies in.)

use crate::model::{Axiom, ClassExpr, DataRange, DataTerms, ExprId, Interner, RangeId, Term};

/// Where an axiom was read from.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Source {
    pub graph: Term,
    /// The triples of its RDF form: its own and those of the expressions it was the first
    /// to read.
    pub triples: Vec<[Term; 3]>,
}

/// An ontology.
#[derive(Debug, Clone, Default)]
pub struct Ontology {
    pub classes: Interner<ClassExpr>,
    pub ranges: Interner<DataRange>,
    /// Every axiom once, sorted.
    pub axioms: Vec<Axiom>,
    /// Per axiom (parallel to `axioms`): where it was read from (once per graph and form).
    pub sources: Vec<Vec<Source>>,
    /// The ids of the properties with a fixed meaning.
    pub builtin: BuiltinProperties,
    /// The literals, datatypes and facets of the data axioms, as the source gives them.
    pub data: DataTerms,
}

/// The properties OWL 2 gives a fixed meaning, by their ids in the source (`None` where
/// the source doesn't have the IRI).
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct BuiltinProperties {
    /// `owl:topObjectProperty`: every pair of individuals.
    pub top_object: Option<Term>,
    /// `owl:bottomObjectProperty`: no pair.
    pub bottom_object: Option<Term>,
    /// `owl:topDataProperty`: every individual with every data value.
    pub top_data: Option<Term>,
    /// `owl:bottomDataProperty`: no pair.
    pub bottom_data: Option<Term>,
}

impl Ontology {
    pub fn class(&self, id: ExprId) -> &ClassExpr {
        self.classes.get(id.0)
    }

    pub fn range(&self, id: RangeId) -> &DataRange {
        self.ranges.get(id.0)
    }
}
