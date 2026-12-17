# Data values: why the regions and witness constants neither add nor lose an answer

This argument justifies the data-value part of the translator `src/translator/owl_to_tptp.py`: in
`TptpEmitter.emit_problem`, the typed (TFF0) problem's datatype predicates and witness constants and its datatype-map
axioms (the README's symbol legend: `dt_integer`, `dt_int_le0`, `dt_int_ge1`, `dt_string`, `dt_def_dt`,
`lit_int_0`, `lit_int_1`).

The three paragraphs under "The argument" are the paper's text, from its section on the translation (paragraph
"Data values"), with only the notation written as on the other pages here. They use five terms that the paper defines
elsewhere; the list under "Terms" gives them in the paper's own words, and the words in square brackets there are
added so that the list stands alone.

## Terms

- **the grammar**: [the grammar from which the suite's ontologies are generated; the README lists its vocabulary
  under "Premise vocabulary"].
- **`N`**: "Let `N` denote the named elements". "The Direct Semantics allows `N` to contain more than the
  denotations of the individual names, and we restrict it to these denotations." [This is the restriction meant by
  "with `N` restricted as for keys".]
- **both sorts**: "In `tff`, two sorts separate the non-empty object and data domains."
- **`d`**: [the suite's one data property `:d`, `dp_d` in the translation.]
- **a printed model**: [a finite model printed by Vampire's finite model building mode; the README's symbol legend
  names its domain elements.]

## The argument

The grammar distinguishes six regions of data values, `{0}`, `{1}`, the negative integers, the integers from two
upward, the strings and all other values. Every allowed data range, including complements and the range defined by
`:dt`, is a union of these regions. We axiomatise the partition and require at least three distinct values in each
region other than `{0}` and `{1}`, named by three *witness constants* of that region. Three values suffice to violate
the largest upper bound the grammar allows, which is two, and the axioms do not bound the size of a model.

Whether the regions supply these values depends on the datatype map. By Theorem DS1 of the Direct Semantics [1, §3],
we can extend the map of the built-in datatypes used here to the OWL 2 datatype map [2, §4] without changing
entailment, and consistency and the satisfiability of `A` reduce to the failure to entail `⊤ ⊑ ⊥` and `A ⊑ ⊥`. Under
the OWL 2 map, the data domain contains the value spaces of `xsd:integer`, `xsd:string` and `owl:rational`
[1, §2.2], so each region other than `{0}` and `{1}` is infinite; the region of other values contains, for instance,
every rational that is not an integer. A refutation therefore carries over to OWL: a model of the ontology and the
tested condition, a counterexample included, with `N` restricted as for keys and the witness constants sent to
distinct values of their regions, is a model of the translation.

Conversely, take a printed model, in which both sorts are finite. We copy its objects disjointly from the OWL data
domain, inject its data values region by region into the matching regions, fixing `0` and `1`, and copy exactly its
`d` edges, so that values outside the image have none. The universal data property occurs only on the right of a
property inclusion, where every interpretation satisfies it, so we let it relate every object to every value. Defined
ranges are recomputed, and the empty data property stays empty. Range memberships on the image, numbers of distinct
successors and key equalities persist, and the result is an OWL model of the ontology that keeps any witness against
the conclusion.

## References

1. Motik, B., Patel-Schneider, P.F., Cuenca Grau, B.: OWL 2 web ontology language direct semantics (second
   edition). W3C Recommendation (2012), https://www.w3.org/TR/owl2-direct-semantics/, 11 December 2012
2. Motik, B., Patel-Schneider, P.F., Parsia, B.: OWL 2 web ontology language structural specification and
   functional-style syntax (second edition). W3C Recommendation (2012), https://www.w3.org/TR/owl2-syntax/,
   11 December 2012
