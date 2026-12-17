#!/usr/bin/env python3
"""Draws the controls of the profile check: 2,000 representatives of the complete tier,
random.Random(20261217).sample over the 2,761,335 line numbers of the dataset record's scope-4-4-4.tsv.xz.

Usage: python3 -I sample_controls.py <record>/scope-4-4-4.tsv.xz OUT.tsv
Writes the chosen lines (`index<TAB>document`) in file order.
"""
import lzma
import random
import sys

N, K, SEED = 2_761_335, 2_000, 20261217
chosen = set(random.Random(SEED).sample(range(N), K))
seen = 0
with lzma.open(sys.argv[1], "rt", encoding="utf-8") as f, \
        open(sys.argv[2], "w", encoding="utf-8", newline="\n") as out:
    for i, line in enumerate(f):
        seen += 1
        if i in chosen:
            out.write(line if line.endswith("\n") else line + "\n")
if seen != N:
    sys.exit(f"expected {N} lines in the record's complete tier, read {seen}")
print(f"{K} of {N} representatives drawn (seed {SEED})")
