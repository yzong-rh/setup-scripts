#!/usr/bin/env bash

set -euo pipefail

repo_dir="$HOME/vllm"

if [[ -e "$repo_dir" ]]; then
  printf 'Warning: %s already exists; skipping vLLM install.\n' "$repo_dir" >&2
  exit 0
fi

git clone "https://github.com/vllm-project/vllm.git" "$repo_dir"

cd "$repo_dir"
# Reset the repo to earlier commit to avoid the issue with precompiled wheels.
git reset HEAD~10 --hard
ve init
source .venv/bin/activate

pre-commit install
