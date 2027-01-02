#!/usr/bin/env bash

set -euo pipefail

installer="$(curl --proto '=https' -fsSL https://sh.rustup.rs)"
bash -c "$installer" -- -y --profile default --component rust-src,rust-analyzer --no-modify-path
