# gpg.zsh

if type gpg > /dev/null; then
	export GPG_TTY=$(tty)
fi
