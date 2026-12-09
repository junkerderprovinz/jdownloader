#!/usr/bin/env bash
# Local Java/ASM checks. They need a JDK under local-tests-out/jdk, which is gitignored.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/local-tests-out"
ASM="$OUT/asm.jar"
JAVA_HOME="$(echo "$OUT"/jdk/jdk-* | awk '{print $1}')"
if [[ ! -x "$JAVA_HOME/bin/javac" ]]; then
  echo "No JDK in local-tests-out/jdk, skipping Java tests" >&2
  exit 0
fi
export JAVA_HOME
export PATH="$JAVA_HOME/bin:$PATH"
mkdir -p "$OUT/classes"
javac -cp "$ASM" -d "$OUT/classes" "$ROOT/local-tests/java/GetDisabledIconPatchTest.java"
java -cp "$OUT/classes:$ASM" GetDisabledIconPatchTest
javac -nowarn --release 21 -cp "$ASM" -d "$OUT/classes" \
  $(find "$ROOT/agent/src" -name '*.java') "$ROOT/local-tests/java/HighlighterPassEventsTest.java"
java -Djava.awt.headless=true -cp "$OUT/classes:$ASM" HighlighterPassEventsTest
