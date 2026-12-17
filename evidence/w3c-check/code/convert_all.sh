#!/usr/bin/env bash
# Converts every RDF/XML ontology under data/cases into Functional-Style Syntax with the OWL API 4.1.3
# from the local Maven cache (no download). Writes data/convert.tsv.
# Usage: bash code/convert_all.sh   (from the w3c-check folder)
set -euo pipefail
M2="$HOME/.m2/repository"
SEP=":"; case "$(uname -s)" in MINGW*|MSYS*|CYGWIN*) SEP=";"; M2="$(cygpath -m "$M2")";; esac
CP=""
for j in \
  net/sourceforge/owlapi/owlapi-distribution/4.1.3/owlapi-distribution-4.1.3.jar \
  com/google/guava/guava/18.0/guava-18.0.jar \
  net/sf/trove4j/trove4j/3.0.3/trove4j-3.0.3.jar \
  org/slf4j/slf4j-api/1.7.25/slf4j-api-1.7.25.jar \
  commons-io/commons-io/2.5/commons-io-2.5.jar \
  com/google/code/findbugs/jsr305/2.0.1/jsr305-2.0.1.jar \
  javax/inject/javax.inject/1/javax.inject-1.jar \
  com/google/inject/guice/4.0/guice-4.0.jar \
  com/google/inject/extensions/guice-multibindings/4.0/guice-multibindings-4.0.jar \
  com/google/inject/extensions/guice-assistedinject/4.0/guice-assistedinject-4.0.jar \
  aopalliance/aopalliance/1.0/aopalliance-1.0.jar \
  org/tukaani/xz/1.5/xz-1.5.jar ; do
  CP="$CP${CP:+$SEP}$M2/$j"
done
mapfile -t FILES < <(find data/cases -name '*.rdf' | sort)
java -cp "$CP" code/Convert.java "${FILES[@]}" > data/convert.tsv
cut -f2 data/convert.tsv | sort | uniq -c
