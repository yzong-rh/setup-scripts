#!/usr/bin/env bash

set -euo pipefail

repo_dir="$HOME/vllm"

if [[ -d "$repo_dir" ]]; then
  printf 'Using existing vLLM checkout: %s\n' "$repo_dir"
  exit 0
fi

git clone "https://github.com/vllm-project/vllm.git" "$repo_dir"

cd "$repo_dir"
# Reset the repo to earlier commit to avoid the issue with precompiled wheels.
git reset HEAD~10 --hard
