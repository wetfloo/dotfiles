#!/usr/bin/env sh
set -e

command -v tmux >/dev/null || exit 0

export TMUX_PLUGIN_MANAGER_PATH="$HOME/.config/tmux/plugins/"
tpm="${TMUX_PLUGIN_MANAGER_PATH}tpm"
[ -d "$tpm" ] || git clone https://github.com/tmux-plugins/tpm "$tpm"

if ! tmux has-session 2>/dev/null; then
	exec "$tpm/bin/install_plugins"
fi

tmux set-environment -g TMUX_PLUGIN_MANAGER_PATH "$TMUX_PLUGIN_MANAGER_PATH"
before=$(printf '%s\n' "$TMUX_PLUGIN_MANAGER_PATH"*/)
"$tpm/bin/install_plugins" | grep -v '^Already installed ".\+"$' || :
if [ "$before" != "$(printf '%s\n' "$TMUX_PLUGIN_MANAGER_PATH"*/)" ] ||
	! tmux list-keys -T prefix I 2>/dev/null | grep -Fq "$tpm/bindings/install_plugins"; then
	tmux source-file "$HOME/.config/tmux/tmux.conf"
fi
