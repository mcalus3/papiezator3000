#!/usr/bin/env bash
set -euo pipefail

export CARGO_HOME="${CARGO_HOME:-$HOME/.cargo}"
export RUSTUP_HOME="${RUSTUP_HOME:-$HOME/.rustup}"
export PATH="$CARGO_HOME/bin:$PATH"

if ! command -v rustup >/dev/null 2>&1; then
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \
        | sh -s -- -y --no-modify-path --profile minimal --default-toolchain 1.85
    export PATH="$CARGO_HOME/bin:$PATH"
fi

rustup toolchain install 1.85 --profile minimal --target wasm32-unknown-unknown

cargo install --locked trunk --version 0.21.14

trunk build --release --public-url /
