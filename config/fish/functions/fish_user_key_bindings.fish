function fish_user_key_bindings
	# fallback for when we're not in tmux
	set -q TMUX; and return

	for mode in (bind --list-modes)
		bind --mode $mode alt-f 'set -x SHELL $(which fish); tmux_sessionizer'
		bind --mode $mode alt-s 'set -x SHELL $(which fish); tmux_join /'
	end
end
