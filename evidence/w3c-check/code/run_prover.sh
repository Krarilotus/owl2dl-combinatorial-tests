#!/usr/bin/env bash
# The prover step: run Vampire 5.1.2 over a problems folder (see code/solve.py). Linux x86-64, Python 3 stdlib,
# curl, sha256sum. Fetches the pinned release zip (bounded: 120 s) and checks both hashes, as the dataset record's
# recheck.sh does. This is the step as run, without the lookup in our job scheduler's cache and its host record.
# Usage, from the w3c-check folder: bash code/run_prover.sh OUTDIR [PROBLEMS_DIR (default problems)]
set -euo pipefail
OUT="${1:?usage: run_prover.sh OUTDIR [PROBLEMS_DIR]}"
P="${2:-problems}"   # the sample run passed suite-sample/problems
mkdir -p "$OUT"
ZIP_SHA=133311fd46ec79e43bb36e8d6376e955094f0d7587f83053dc3e364eb269009e
BIN_SHA=b9bd7e666a2037920edab3ad3d5a8aeb6e290adf7410ef1ea2edafa056a9e3b1
URL=https://github.com/vprover/vampire/releases/download/v5.1.2/vampire-Linux-X64.zip
D="$OUT/vampire-dl"
mkdir -p "$D"
curl -fsSL --max-time 120 -o "$D/v.zip" "$URL"
echo "$ZIP_SHA  $D/v.zip" | sha256sum -c -
python3 -c 'import sys, zipfile; zipfile.ZipFile(sys.argv[1]).extractall(sys.argv[2])' "$D/v.zip" "$D"
V="$(find "$D" -type f -name vampire | head -n 1)"
chmod +x "$V"
echo "$BIN_SHA  $V" | sha256sum -c -
echo "vampire: fetched $URL" > "$OUT/vampire-source.txt"
"$V" --version > "$OUT/vampire-version.txt"
python3 code/solve.py "$V" "$P" "$OUT/solve" "${WORKERS:-2}" 2>&1 | tee "$OUT/solve.log"
cp "$P/index.tsv" "$OUT/index.tsv"
