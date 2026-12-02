# .zshrc

HISTSIZE=1000000
SAVEHIST=$HISTSIZE

setopt hist_reduce_blanks
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt inc_append_history
setopt share_history

# brew
if [ -d /opt/homebrew/bin ] ; then
	p="/opt/homebrew/bin"
	if [ -d "/opt/homebrew/opt/coreutils/libexec/gnubin" ]; then
		p="${p}:/opt/homebrew/opt/coreutils/libexec/gnubin"
	fi

	if [ -d "/opt/homebrew/opt/openjdk/bin" ]; then
		p="${p}:/opt/homebrew/opt/openjdk/bin"
	fi

	PATH="${p:+${p}:}${PATH}"
	eval "$(brew shellenv)"
fi


# zplug
source ~/.zplug/init.zsh

# ua
zplug uatuko/dotfiles, use:"zshrc.d/*", defer:2

# pure
zplug mafredri/zsh-async, from:github
zplug sindresorhus/pure, use:pure.zsh, from:github, as:theme

# [zplug] install
if ! zplug check; then
	zplug install
fi

# [zplug] load plugins
zplug load


# fzf
if [ -f ~/.fzf.zsh ]; then
	source ~/.fzf.zsh
elif [ -x "$(which fzf)" ]; then
	source <(fzf --zsh)
fi

# Drop duplicates from PATH
typeset -aU path

