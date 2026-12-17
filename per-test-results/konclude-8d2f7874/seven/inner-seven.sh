#!/usr/bin/env bash
# Owl:Thing SubClassOf X on 9 suite tests (the 7 that differ at Konclude 8d2f7874 and 2 controls that match) by two
# routes, each call alone (one at a time), every command line, exit status and full output kept:
#   cli      Konclude classification -w 1 -i <premise> -o <hierarchy>, three times (the table's route); the hierarchy
#            file is kept as Konclude wrote it
#   owllink  Konclude owllinkfile -w 1 -i <request> -o <response>, three times, the request in the form of the
#            developers' own conformance cases (Tests/cases/owl2dl-combinatorial/o2c-*-request.xml at 8d2f7874)
#   owllink-default  the same request once without -w (Konclude's default workers)
#   inner-seven.sh STATE    head (8d2f7874 built from source) | release (v0.7.0-1138 Linux release zip, sha checked)
# Mounts: /kit (this folder: cases/<test>.ofn, cases/<test>-request.xml, cases/tests.txt), /out.
set -u
export DEBIAN_FRONTEND=noninteractive
STATE=$1
OUT=/out/seven-$STATE
mkdir -p "$OUT/cli" "$OUT/owllink" "$OUT/owllink-default" /work
trap 'chown -R "${HOST_UID:-0}:${HOST_GID:-0}" /out 2>/dev/null || true' EXIT
status() { echo "$1 exit $2" | tee -a "$OUT/status.txt"; }
cd /work || exit 1
if [ "$STATE" = head ]; then
{ apt-get update && apt-get install -y --no-install-recommends ca-certificates git g++ make qt5-qmake qtbase5-dev; } \
  > "$OUT/apt.txt" 2>&1
rc=$?; status apt "$rc"; [ "$rc" = 0 ] || exit 1
HEAD_COMMIT=8d2f7874686f86d422ea093e7bea7c36f76d1c52
timeout 600 git clone -q https://github.com/konclude/Konclude.git > "$OUT/build.txt" 2>&1
rc=$?; status clone "$rc"; [ "$rc" = 0 ] || exit 1
cd Konclude || exit 1
git checkout -q "$HEAD_COMMIT" >> "$OUT/build.txt" 2>&1
rc=$?; status checkout "$rc"; [ "$rc" = 0 ] || exit 1
git log -1 --format='%H %cI %s' > "$OUT/commit.txt"
timeout 300 qmake -o Makefile KoncludeWithoutRedland.pro >> "$OUT/build.txt" 2>&1
rc=$?; status qmake "$rc"; [ "$rc" = 0 ] || exit 1
timeout 5400 make -j"$(nproc)" >> "$OUT/build.txt" 2>&1
rc=$?; status make "$rc"; [ "$rc" = 0 ] || exit 1
BIN=/work/Konclude/Release/Konclude
else
  { apt-get update && apt-get install -y --no-install-recommends ca-certificates curl python3 libglib2.0-0t64; } > "$OUT/apt.txt" 2>&1
  rc=$?; status apt "$rc"; [ "$rc" = 0 ] || exit 1
  KZIP=Konclude-v0.7.0-1138-Linux-x64-GCC-Static-Qt5.12.10.zip
  timeout 300 curl -fsSL -o "$KZIP" "https://github.com/konclude/Konclude/releases/download/v0.7.0-1138/$KZIP"
  status download $?
  echo "37216c18f45a80165aec1e76aeefd62d933d6a3f8f134c5aca0707c676fda76e  $KZIP" | sha256sum -c - > "$OUT/zip-sha.txt" 2>&1
  rc=$?; status zip-sha256 "$rc"; [ "$rc" = 0 ] || exit 1
  python3 -m zipfile -e "$KZIP" unpacked; status unzip $?
  BIN="$(find /work/unpacked -type f -path '*/Binaries/Konclude' | head -1)"
  [ -n "$BIN" ] || BIN="$(find /work/unpacked -type f -name Konclude | head -1)"
  chmod +x "$BIN"
  if ldd "$BIN" 2>&1 | grep -q "libpcre.so.3 => not found"; then
    PDEB=libpcre3_8.39-13ubuntu0.22.04.1_amd64.deb
    timeout 120 curl -fsSL -o "$PDEB" "http://security.ubuntu.com/ubuntu/pool/main/p/pcre3/$PDEB"
    echo "0d1eb051047eb0c637c893f618f45e1d419863bfa3bc821897ee05ad418ba22e  $PDEB" | sha256sum -c - >> "$OUT/zip-sha.txt" 2>&1
    rc=$?; status libpcre3-sha256 "$rc"; [ "$rc" = 0 ] || exit 1
    dpkg-deb -x "$PDEB" /work/pcre
    export LD_LIBRARY_PATH="$(dirname "$(find /work/pcre -name 'libpcre.so.3*' | head -1)")"
  fi
  echo "v0.7.0-1138 release zip" > "$OUT/commit.txt"
fi
sha256sum "$BIN" > "$OUT/binary.txt"
mkdir -p /work/c && cp /kit/cases/* /work/c/ && cd /work/c || exit 1
sha256sum /work/c/* > "$OUT/cases.sha256"
for T in $(cat tests.txt); do
  for A in 1 2 3; do
    F="$OUT/cli/$T-a$A"
    CMD="$BIN classification -w 1 -i /work/c/$T.ofn -o $F.xml"
    { echo "\$ $CMD"; timeout 400 $CMD 2>&1; echo "rc=$?"; } > "$F.txt"
  done
  for A in 1 2 3; do
    F="$OUT/owllink/$T-a$A"
    CMD="$BIN owllinkfile -w 1 -i /work/c/$T-request.xml -o $F-response.xml"
    { echo "\$ $CMD"; timeout 400 $CMD 2>&1; echo "rc=$?"; } > "$F.txt"
  done
  F="$OUT/owllink-default/$T"
  CMD="$BIN owllinkfile -i /work/c/$T-request.xml -o $F-response.xml"
  { echo "\$ $CMD"; timeout 400 $CMD 2>&1; echo "rc=$?"; } > "$F.txt"
done
status done 0
