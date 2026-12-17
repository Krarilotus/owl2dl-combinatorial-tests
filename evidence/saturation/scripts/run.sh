#!/usr/bin/env bash
# The run's one step, from a folder holding problems/, provers.py and run.sh (copy the two scripts beside
# evidence/saturation/problems/): fetch Vampire 5.1.2 (release zip, hash checked) and build E 3.5.14 from its
# commit's source, then run provers.py over the 133 problems. Outputs go to the folder named by RUN_OUT.
# Usage: RUN_OUT=<folder> bash run.sh <workers> <deadline seconds> <MB per process> [provers.py options, e.g. --only F,G --vampire-only]
# As run: 8 3600 3600 (both provers); then 1 3600 14000 --only <the four problems> --vampire-only.
set -euo pipefail
WORKERS="${1:?usage: run.sh <workers> <deadline s> <MB per process>}"
DEADLINE="${2:?usage: run.sh <workers> <deadline s> <MB per process>}"
MEM_MB="${3:?usage: run.sh <workers> <deadline s> <MB per process>}"
shift 3
EXTRA=("$@")
VAMPIRE_ONLY=no
for x in "${EXTRA[@]}"; do [ "$x" = "--vampire-only" ] && VAMPIRE_ONLY=yes; done
OUT="${RUN_OUT:?set RUN_OUT to the output folder}"
SRC="$(cd "$(dirname "$0")" && pwd)"
WORK="$PWD/../work-infmod"
mkdir -p "$WORK"
{
  echo "uname=$(uname -srm)"
  echo "start_utc=$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "workers=$WORKERS deadline_s=$DEADLINE"
  echo "nproc=$(nproc)"
  grep -E '^(MemTotal|MemAvailable)' /proc/meminfo
  python3 --version
} > "$OUT/meta.txt" 2>&1

timeout 300 curl -fsSL -o "$WORK/vampire.zip" \
  https://github.com/vprover/vampire/releases/download/v5.1.2/vampire-Linux-X64.zip
echo "133311fd46ec79e43bb36e8d6376e955094f0d7587f83053dc3e364eb269009e  $WORK/vampire.zip" | sha256sum -c - > "$OUT/vampire-hash.txt"
mkdir -p "$WORK/vampire"
python3 -I -m zipfile -e "$WORK/vampire.zip" "$WORK/vampire"   # no unzip on every host
V_BIN="$WORK/vampire/vampire"
chmod +x "$V_BIN"
echo "b9bd7e666a2037920edab3ad3d5a8aeb6e290adf7410ef1ea2edafa056a9e3b1  $V_BIN" | sha256sum -c - >> "$OUT/vampire-hash.txt"
"$V_BIN" --version > "$OUT/vampire-version.txt" 2>&1 || true

COMMIT="716bee844b673fbf3b822dcd8f81132bcc80204a"
timeout 300 curl -fsSL -o "$WORK/E.tgz" "https://github.com/eprover/eprover/archive/${COMMIT}.tar.gz" > "$OUT/build.log" 2>&1
cp "$WORK/E.tgz" "$OUT/eprover-source.tar.gz"   # E's documentation and source, for reading what its modes claim
if [ "$VAMPIRE_ONLY" = yes ]; then
  E_BIN=/bin/false   # not run
  sha256sum "$WORK/vampire.zip" "$V_BIN" "$WORK/E.tgz" | sed "s#$WORK/##" > "$OUT/checksums.txt"
else
  mkdir -p "$WORK/e-src"
  tar -xzf "$WORK/E.tgz" -C "$WORK/e-src" --strip-components=1
  ( cd "$WORK/e-src" && ./configure && make -j"$WORKERS" ) >> "$OUT/build.log" 2>&1
  E_BIN="$WORK/e-src/PROVER/eprover"
  "$E_BIN" --version > "$OUT/e-version.txt" 2>&1
  grep -q "^E 3.5.14 " "$OUT/e-version.txt" || { echo "not E 3.5.14: $(cat "$OUT/e-version.txt")"; exit 3; }
  sha256sum "$WORK/vampire.zip" "$V_BIN" "$WORK/E.tgz" "$E_BIN" | sed "s#$WORK/##" > "$OUT/checksums.txt"
fi

python3 -I -B "$SRC/provers.py" --problems "$SRC/problems" --vampire "$V_BIN" --eprover "$E_BIN" \
  --out "$OUT" --workers "$WORKERS" --deadline "$DEADLINE" --mem-mb "$MEM_MB" "${EXTRA[@]}"
echo "end_utc=$(date -u +%Y-%m-%dT%H:%M:%SZ)" >> "$OUT/meta.txt"
rm -rf "${WORK:?}"
