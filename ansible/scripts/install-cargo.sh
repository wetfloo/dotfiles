#!/usr/bin/env bash

set -euo pipefail

installer="$(curl --proto '=https' -fsSL https://sh.rustup.rs)"
bash -c "$installer" -- -y --profile default --component rust-src,rust-analyzer --no-modify-path
# run tests, `set -e` would fail if any of those fail
test -s "$HOME/.cargo/env"
test -s "$HOME/.cargo/env.fish"
. "$HOME/.cargo/env"
cargo --version
