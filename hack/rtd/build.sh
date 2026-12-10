#!/usr/bin/env bash
# Runs every build.commands entry from .readthedocs.yaml, each in its own shell like Read the Docs does.
set -euo pipefail

yq '.build.commands[]' .readthedocs.yaml | while IFS= read -r cmd; do
  echo "+ $cmd"
  bash -e -c "$cmd" </dev/null
done
