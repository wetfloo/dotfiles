#!/usr/bin/env bash

set -euo pipefail

installer="$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" || exit 1
bash -c "$installer"
