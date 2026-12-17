#!/bin/sh
# Uniform protocol adapter for run_suite.py --cmd: the released smallscope.CheckEntailment in a
# fresh JVM per question. The runner's time limit per test is the only one that decides: the
# reasoner's own limit is set above it (T + 10 s), and the JVM is killed at T + 1 s so that none
# outlives a runner time-out by more than about one second.
# usage: check.sh JAR REASONER PREMISE CONCLUSION [T [HEAP]]
#   T     the runner's time limit in seconds: pass {timeout}; default 600, the runner's default
#         (JVM killed at 601 s, reasoner limit 610 s)
#   HEAP  the JVM's -Xmx, e.g. 8g; default none, Java's own default heap
#   e.g. --cmd 'adapters/java/check.sh src/runner/target/dl-runner.jar hermit {premise} {conclusion} {timeout}'
# The first run used T = 20 and HEAP = 1536m (adapters/as-run/check.sh).
# stdout is CheckEntailment's own. The reasoner's log lines other than SLF4J's start-up notice
# are joined into one stderr line, which the runner keeps in its detail column.
t="${5:-600}"
heap="${6:-}"
err=$(mktemp)
timeout -s KILL $((t + 1)) java ${heap:+-Xmx"$heap"} -cp "$1" smallscope.CheckEntailment "$2" "$3" "$4" $((t + 10)) 2> "$err"
rc=$?
grep -v '^SLF4J' "$err" | tr '\n' ' ' | cut -c1-400 >&2
echo >&2
rm -f "$err"
exit $rc
