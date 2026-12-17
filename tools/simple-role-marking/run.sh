#!/usr/bin/env bash
# Two markings of composite properties, and the OWL API's profile check on the ontologies they disagree on.
# See README.md in this folder. Usage, from anywhere:
#   tools/simple-role-marking/run.sh all OUT_DIR RECORD_DIR   # every stage below, in order
#   tools/simple-role-marking/run.sh enumerate OUT_DIR        # Rust: counts.tsv, differing.tsv
#   tools/simple-role-marking/run.sh controls OUT_DIR RECORD_DIR  # Python: controls-2000.tsv from the record
#   tools/simple-role-marking/run.sh profile OUT_DIR          # JDK and Maven: the two profile-check summaries
#   tools/simple-role-marking/run.sh check OUT_DIR            # compares the outputs with expected/
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$here/../.." && pwd)"
stage="${1:?stage: all, enumerate, controls, profile or check}"
mkdir -p "${2:?OUT_DIR}"
out="$(cd "$2" && pwd)"

enumerate() {
  # A patched copy of the enumerator; the released src/enumerator is not changed.
  rm -rf "$out/enumerator"
  mkdir -p "$out/enumerator"
  cp -r "$root/src/enumerator/Cargo.toml" "$root/src/enumerator/Cargo.lock" \
        "$root/src/enumerator/rust-toolchain.toml" "$root/src/enumerator/src" "$out/enumerator/"
  if command -v patch > /dev/null; then
    (cd "$out/enumerator" && patch -p1 --quiet < "$here/scope-marking.patch")
  else
    # Outside any repository, so that git applies the paths relative to the copy.
    (cd "$out/enumerator" && GIT_CEILING_DIRECTORIES="$out" git apply "$here/scope-marking.patch")
  fi
  mkdir -p "$out/enumerator/examples"
  cp "$here/simple_marking.rs" "$out/enumerator/examples/"
  (cd "$out/enumerator" && cargo run --release --locked --quiet --example simple_marking -- "$out")
}

controls() {
  python3 -I "$here/sample_controls.py" "${1:?RECORD_DIR}/scope-4-4-4.tsv.xz" "$out/controls-2000.tsv"
}

profile() {
  rm -rf "$out/profile"
  cp -r "$here/profile" "$out/profile"
  (cd "$out/profile" && mvn -q -B ${MVN_FLAGS:-} compile dependency:copy-dependencies)
  local cp="$out/profile/target/classes:$out/profile/target/dependency/*"
  java -Xmx1g -cp "$cp" check.ProfileCheck literal-only "$out/differing.tsv" 6 \
    "$out/literal-only.tsv" "$out/literal-only-summary.txt"
  if [ -f "$out/controls-2000.tsv" ]; then
    java -Xmx1g -cp "$cp" check.ProfileCheck control "$out/controls-2000.tsv" 1 \
      "$out/controls.tsv" "$out/controls-summary.txt"
  fi
}

check() {
  local bad=0
  for f in counts.tsv literal-only-summary.txt controls-summary.txt; do
    if [ ! -f "$out/$f" ]; then
      echo "$f: not made (stage not run)"
      bad=1
    elif cmp -s "$here/expected/$f" "$out/$f"; then
      echo "$f: MATCH"
    else
      echo "$f: DIFFERS from expected/$f"
      bad=1
    fi
  done
  if [ -f "$out/differing.tsv" ] && (cd "$out" && sha256sum -c --quiet "$here/expected/differing.tsv.sha256"); then
    echo "differing.tsv: MATCH"
  else
    echo "differing.tsv: DIFFERS from expected/differing.tsv.sha256"
    bad=1
  fi
  [ "$bad" = 0 ] && echo "ALL MATCH"
  return "$bad"
}

case "$stage" in
  all) enumerate; controls "${3:?RECORD_DIR}"; profile; check ;;
  enumerate) enumerate ;;
  controls) controls "${3:?RECORD_DIR}" ;;
  profile) profile ;;
  check) check ;;
  *) echo "unknown stage $stage" >&2; exit 2 ;;
esac
