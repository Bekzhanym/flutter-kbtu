#!/usr/bin/env bash
set -u
cd "$(dirname "$0")/.."

out=$(
  grep -rl "package:http" lib/ | grep -v -e core/network -e _repository.dart
  grep -rl "package:flutter/material" lib/ | grep -e _model.dart -e _provider.dart -e _repository.dart -e core/network
  grep -rl "HttpUserRepository(" lib/ | grep -v -e core/get_it/injection_container.dart -e http_user_repository.dart
  grep -rl "fromEnvironment" lib/ | grep -v core/env.dart
)

if [ -n "$out" ]; then
  echo "$out"
  exit 1
fi
