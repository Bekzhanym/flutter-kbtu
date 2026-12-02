#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

version=$(grep '^version:' pubspec.yaml | awk '{print $2}')
out="releases/$version"

if [ ! -f android/key.properties ]; then
  echo "android/key.properties is missing: create the upload key first"
  exit 1
fi

flutter build apk --release --split-per-abi --obfuscate \
  --split-debug-info=build/symbols --dart-define-from-file=env/prod.json

rm -rf "$out"
mkdir -p "$out/symbols"
cp build/app/outputs/flutter-apk/app-arm64-v8a-release.apk "$out/users-$version-arm64.apk"
cp build/symbols/* "$out/symbols/"
ls -la "$out" "$out/symbols"
