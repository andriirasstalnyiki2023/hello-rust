#!/usr/bin/env bash
set -euo pipefail

if ! command -v rustc >/dev/null 2>&1; then
    echo "Rust compiler (rustc) is not installed or not on PATH." >&2
    exit 1
fi

if ! command -v cargo >/dev/null 2>&1; then
    echo "Cargo is not installed or not on PATH." >&2
    exit 1
fi

echo "Checking Rust formatting..."
cargo fmt --check

echo "Running tests..."
cargo test

echo "Building release artifacts..."
cargo build --release

echo "CI checks passed."
