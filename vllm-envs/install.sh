#!/usr/bin/env bash

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
vllm_dir="$HOME/vllm"

uv tool install --upgrade git+https://github.com/neuralmagic/vllm-envs.git
install -D -m 0644 "$script_dir/config.toml" \
  "$HOME/.cache/vllm-envs/config.toml"

if [[ ! -d "$vllm_dir" ]]; then
  printf 'Warning: %s does not exist; skipping ve init.\n' "$vllm_dir" >&2
  exit 0
fi

# ve init assembles the checkout's .venv; a failure here must not abort setup.
if ! (cd "$vllm_dir" && ve init); then
  printf 'Warning: ve init failed in %s; continuing.\n' "$vllm_dir" >&2
fi
