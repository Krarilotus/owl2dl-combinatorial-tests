//! Every OWL 2 DL ontology up to a bound ([`scope`]), with the parts of an OWL 2 structural
//! model it builds them in ([`model`], [`mapping`]) and writes them from ([`functional`]).

pub mod functional;
pub mod fuzz;
pub mod mapping;
pub mod model;
pub mod scope;
