#!/usr/bin/env bash

set -euo pipefail

installer="$(curl -fsSL https://get.chezmoi.io/lb)"
bash -c "$installer" -- -b "$HOME/.local/bin"
