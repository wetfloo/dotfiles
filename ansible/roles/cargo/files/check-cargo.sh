#!/usr/bin/env bash

set -euo pipefail

test -s "$HOME/.cargo/env"
test -s "$HOME/.cargo/env.fish"
. "$HOME/.cargo/env"
cargo --version
