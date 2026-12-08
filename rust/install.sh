#!/usr/bin/env bash

set -euo pipefail

vllm_dir="$HOME/vllm"

export CARGO_HOME="$HOME/.local"
export PATH="$CARGO_HOME/bin:$PATH"

mkdir -p "$CARGO_HOME"

if [[ ! -x "$CARGO_HOME/bin/rustup" ]]; then
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \
    | sh -s -- -y --no-modify-path --profile minimal --default-toolchain none
fi

# The vLLM checkout pins its toolchain in rust-toolchain.toml; let rustup
# resolve it from the file instead of parsing it ourselves.
if [[ ! -f "$vllm_dir/rust-toolchain.toml" ]]; then
  printf 'Warning: %s has no rust-toolchain.toml; skipping Rust toolchain install.\n' "$vllm_dir" >&2
  exit 0
fi

cd "$vllm_dir"
rustup toolchain install
rustup component add rustfmt clippy rust-analyzer
