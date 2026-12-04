#!/usr/bin/env bash
# One command: clone the claim dossiers and verify every bundle in them.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$ROOT/clones"
for repo in \
  cain-42-claim-inheritance \
  cain-42-claim-discovery-allocation \
  cain-42-claim-governed-memory \
  cain-42-claim-poison-boundary \
  cain-42-claim-verification-craft \
  cain-42-claim-real-workloads \
  cain-42-claim-cross-host-durability \
  cain-42-claim-model-proposed-rsi; do
  if [ ! -d "$ROOT/clones/$repo" ]; then
    git clone --depth 1 "https://github.com/cainstudio/$repo.git" "$ROOT/clones/$repo"
  fi
  echo "== $repo"
  ( cd "$ROOT/clones/$repo" && python3 verify_all.py --full )
done
