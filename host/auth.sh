#!/usr/bin/env bash

cd "$HOME/vllm"
source .venv/bin/activate
gh auth login
hf auth login
