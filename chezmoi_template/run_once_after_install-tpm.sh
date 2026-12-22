#!/usr/bin/env sh
set -e

tpm="$HOME/.tmux/plugins/tpm"
[ -d "$tpm" ] || git clone https://github.com/tmux-plugins/tpm "$tpm"

if tmux has-session 2>/dev/null; then
	tmux source-file "$HOME/.config/tmux/tmux.conf"
	"$tpm/bin/install_plugins"
	"$tpm/tpm"
	tmux source-file "$HOME/.config/tmux/tmux.conf"
else
	# A new server needs the plugin path before TPM can query it.
	TMUX_PLUGIN_MANAGER_PATH="$HOME/.config/tmux/plugins/" "$tpm/bin/install_plugins"
fi
