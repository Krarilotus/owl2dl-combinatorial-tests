#!/bin/sh
# Java adapter of the second run: adapters/java/check.sh as the first run used it, with its limits lifted.
# Differences from the first run's file (adapters/as-run/check.sh): -Xmx18g (was -Xmx1536m; one value on both
# machines, which leaves at least 2 GiB of the smaller job's 22 GB for the JVM's own needs); -Xss1g (was the JVM's
# default thread stack, 1 MiB on Linux x64: the complete tier's record has 18 StackOverflowErrors, so the stack is a
# limit that could bind; 1 GiB is reserved address space, not committed memory); the reasoner's own limit
# RP_GUARD_S seconds, by default 360 (was 30 s); the second run set it 60 s above its limit per question (360 s for
# 300 s, 660 s for 600 s), so that limit alone decides; no `timeout -s KILL 21` (the driver stops the process tree at
# its limit, after a thread dump); the JVM's full standard error is kept in $RP_CALLDIR/java.err for the record.
# The answer (stdout) and the one joined standard-error line the runner keeps in `detail` are produced as before.
# usage: check.sh JAR REASONER PREMISE CONCLUSION
err="${RP_CALLDIR:-${TMPDIR:-/tmp}}/java.err"
java -Xmx18g -Xss1g -cp "$1" smallscope.CheckEntailment "$2" "$3" "$4" "${RP_GUARD_S:-360}" 2> "$err"
rc=$?
grep -v '^SLF4J' "$err" | tr '\n' ' ' | cut -c1-400 >&2
echo >&2
exit $rc
