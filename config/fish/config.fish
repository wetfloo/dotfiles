# Hide welcome message
set fish_greeting

fish_vi_key_bindings

set -gx COLORTERM truecolor
set -gx EDITOR nvim
set -gx VISUAL "$EDITOR"

set -g fish_prompt_pwd_full_dirs 2
set -g fish_prompt_pwd_dir_length 3

if isatty stdin
	set -gx GPG_TTY (tty)
end

# Source modular config files
for file in ~/.config/fish/conf.d/*.fish
	source $file
end

# Load os-specific stuff
for file in ~/.config/fish/os_local/*.fish
	source $file
end

if test -x "/opt/homebrew/bin/brew"
	/opt/homebrew/bin/brew shellenv fish | source
end

if test -e "$HOME/.cargo/env.fish"
	source "$HOME/.cargo/env.fish"
end

fish_add_path --move \
	"$HOME/.local/bin" \
	"$HOME/.bin" \
	"$HOME/.cargo/bin" \
	"$HOME/go/bin" \
	"$HOME/.docker/bin"

if test -d /opt/homebrew/opt/llvm
	set -gx LDFLAGS "-L/opt/homebrew/opt/llvm/lib $LDFLAGS"
	set -gx CPPFLAGS "-L/opt/homebrew/opt/llvm/include $CPPFLAGS"
end

if command -vq zoxide
	zoxide init fish | source
else
	alias z='cd'
end

if command -vq fzf
	fzf --fish | source
end

if command -vq sccache
	set -gx RUSTC_WRAPPER sccache
end

if command -vq nvim
	set -gx MANPAGER "nvim +Man! -c 'set nospell'"
	abbr --add v 'nvim'
end

if command -vq eza
	alias zall='eza -al --color=auto --group-directories-first --icons=auto' # all files and dirs, long format
	alias zal='eza -a --color=auto --group-directories-first --icons=auto' # all files and dirs
	alias zl='eza -l --color=auto --group-directories-first --icons=auto' # long format
	alias zt='eza -aT --color=auto --group-directories-first --icons=auto' # tree listing
	alias zd="eza -a | rg '^\.'" # show only dotfiles
else
	alias zall='ls -la'
	alias zal='ls -a'
	alias zl='ls -l'
end

alias rust-rdoc='python3 -m http.server 8000 --bind 127.0.0.1 --directory "$(rustc --print sysroot)/share/doc/rust/html"'

# assumes `target/doc` in the workspace root
function rust-cdoc
	cargo doc $argv
	or return

	python3 -m http.server 8001 --bind 127.0.0.1 --directory target/doc
end

alias shizukustart='adb shell /data/app/~~zjlb9yl1jh2ZUm-gurEdOQ==/moe.shizuku.privileged.api-Orj9Hf7am-PiiO0PTswI6g==/lib/arm64/libshizuku.so'

alias rm='rm -i'
alias cp='cp -ai'

abbr --add --position command deq 'xattr -d com.apple.quarantine'

abbr --add --command tar comp -- '-v -c -a -f'
abbr --add --command tar decomp -- '-x -f'

if command -vq caffeinate
	alias decaf='killall -9 caffeinate'

	function caf
		killall -q -9 caffeinate
		if test (count $argv) -eq 0
			caf -ism
		else
			nohup > /dev/null -- caffeinate $argv &
		end
		return 0
	end
end

function sshpf -d "Port forward using ssh" -w "ssh" -a localport remoteport host
	if test (count $argv) -eq 0
		echo "Usage: sshpf <localport> <remoteport> <host>"
		return 1
	end

	ssh -fNL $localport:127.0.0.1:$remoteport $host
end

function extract --description "Extract various archive formats"
	if test (count $argv) -eq 0
		echo "Usage: extract <archive_file>"
		return 1
	end

	switch $argv[1]
	case '*.tar.bz2'
		tar xjf $argv[1]
	case '*.tar.gz'
		tar xzf $argv[1]
	case '*.bz2'
		bunzip2 $argv[1]
	case '*.rar'
		unrar x $argv[1]
	case '*.gz'
		gunzip $argv[1]
	case '*.tar'
		tar xf $argv[1]
	case '*.tbz2'
		tar xjf $argv[1]
	case '*.tgz'
		tar xzf $argv[1]
	case '*.zip'
		unzip $argv[1]
	case '*.Z'
		uncompress $argv[1]
	case '*.7z'
		7z x $argv[1]
	case '*'
		echo "Don't know how to extract '$argv[1]'"
		return 1
	end
end

# keep-sorted start
set -gx BINSTALL_DISABLE_TELEMETRY true
set -gx CAVEMAN_TELEMETRY 0
set -gx DISABLE_ERROR_REPORTING 1
set -gx DISABLE_TELEMETRY 1
set -gx DOTNET_CLI_TELEMETRY_OPTOUT 1
set -gx DO_NOT_TRACK 1
set -gx HOMEBREW_NO_ANALYTICS 1
set -gx POWERSHELL_TELEMETRY_OPTOUT 1
set -gx YARN_ENABLE_TELEMETRY 0
# keep-sorted end

# https://github.com/3rd/image.nvim/tree/4007cddc4cfc1b5ddd49744a38362e7b0432b3a0?tab=readme-ov-file#installing-imagemagick
#if command -vq magick and command -vq brew and [ "$(which magick)" = "$(brew --prefix)/bin/magick)" ]
#    set -gx DYLD_LIBRARY_PATH "$(brew --prefix)/lib $DYLD_LIBRARY_PATH"
#end
