#!/usr/bin/env bash
set -u
cd "$(dirname "$0")/.."

grep -rl "package:http" lib/ | grep -vE '^lib/core/api/|_repository\.dart$'
grep -rl "fromEnvironment" lib/ | grep -v '^lib/core/env\.dart$'
grep -rln "Http[A-Z][A-Za-z]*Repository(" lib/ | grep -vE '^lib/main\.dart$|/http_[a-z_]+_repository\.dart$'
grep -rn "print(" lib/ | grep -v "debugPrint("
grep -rnE "catch \(e\) *\{ *\}" lib/
grep -rn "getTemporaryDirectory" lib/
exit 0
