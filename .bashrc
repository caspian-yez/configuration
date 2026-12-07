# history
HISTSIZE=10000
HISTFILESIZE=20000
export HISTTIMEFORMAT="%Y-%m-%d %T "

# Alias definitions.
if [ -r "$HOME/.bash_aliases" ]; then
	. "$HOME/.bash_aliases"
fi

OS="$(uname)"
if [ "${OS}" = "Darwin" ]; then
	export HOMEBREW_API_DOMAIN="https://mirrors.cernet.edu.cn/homebrew-bottles/api"
	export HOMEBREW_BOTTLE_DOMAIN="https://mirrors.cernet.edu.cn/homebrew-bottles"
	export HOMEBREW_BREW_GIT_REMOTE="https://mirrors.cernet.edu.cn/homebrew/brew.git"
	export PATH="/opt/homebrew/bin:$PATH"
	export LANG="en_US.UTF-8"
	export LC_ALL="en_US.UTF-8"
	if [ -r "/opt/homebrew/etc/profile.d/bash_completion.sh" ]; then
		. "/opt/homebrew/etc/profile.d/bash_completion.sh"
	fi
fi
