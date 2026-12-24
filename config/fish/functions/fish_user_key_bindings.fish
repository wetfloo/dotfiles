function fish_user_key_bindings
	# fallback for when we're not in tmux
	set -q TMUX; and return

	# terminals can report shift as uppercase, a modifier, or both
	for mode in (bind --list-modes)
		for key in alt-F alt-shift-f alt-shift-F
			bind --mode $mode $key 'set -x SHELL $(which fish); tmux_sessionizer'
		end
		for key in alt-S alt-shift-s alt-shift-S
			bind --mode $mode $key 'set -x SHELL $(which fish); tmux_join /'
		end
	end
end
