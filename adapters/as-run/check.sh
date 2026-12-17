#!/bin/sh
# Uniform protocol adapter for run_suite.py --cmd: the released smallscope.CheckEntailment in a
# fresh JVM per question. The runner's 20 s per test is the only time limit that decides: the
# reasoner's own limit is set above it (30 s), and the JVM is killed at 21 s so that none
# outlives a runner time-out by more than about one second.
# usage: check.sh JAR REASONER PREMISE CONCLUSION
# stdout is CheckEntailment's own. The reasoner's log lines other than SLF4J's start-up notice
# are joined into one stderr line, which the runner keeps in its detail column.
err=$(mktemp)
timeout -s KILL 21 java -Xmx1536m -cp "$1" smallscope.CheckEntailment "$2" "$3" "$4" 30 2> "$err"
rc=$?
grep -v '^SLF4J' "$err" | tr '\n' ' ' | cut -c1-400 >&2
echo >&2
rm -f "$err"
exit $rc
