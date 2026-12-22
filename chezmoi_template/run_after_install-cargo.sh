#!/usr/bin/env sh
set -e

export PATH="${CARGO_HOME:-$HOME/.cargo}/bin:$PATH"

installer=$(mktemp)
trap 'rm -f "$installer"' EXIT

if ! cargo --version >/dev/null 2>&1; then
	if command -v rustup >/dev/null; then
		rustup toolchain install stable --profile minimal
		rustup default >/dev/null 2>&1 || rustup default stable
	else
		curl --proto '=https' --tlsv1.2 -fsS https://sh.rustup.rs -o "$installer"
		sh "$installer" -y --profile minimal --no-modify-path
	fi
	cargo --version
fi

if ! cargo-binstall -V >/dev/null 2>&1; then
	curl --proto '=https' --tlsv1.2 -fsSL \
		https://raw.githubusercontent.com/cargo-bins/cargo-binstall/main/install-from-binstall-release.sh -o "$installer"
	bash "$installer"
	cargo-binstall -V
fi

if ! cargo-install-update --version >/dev/null 2>&1; then
	cargo-binstall --no-confirm --disable-strategies compile --force cargo-update
	cargo-install-update --version
fi

if ! sccache --version >/dev/null 2>&1; then
	cargo-binstall --no-confirm --disable-strategies compile --force sccache
	sccache --version
fi
