# ~/.zshrc
# Homebrew itself is set up in ~/.zprofile (`brew shellenv`).

export PATH="$HOME/bin:$HOME/.local/bin:$PATH"

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=32768
SAVEHIST=32768
setopt HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE SHARE_HISTORY

# Jump to a directory stored in a variable: `cd name`, see
# https://zsh.sourceforge.io/Intro/intro_16.html
setopt cdablevars

###############################################################################
# oh-my-zsh (installed by brew.sh)                                            #
###############################################################################

export ZSH="$HOME/.oh-my-zsh"

# The prompt comes from Starship, so oh-my-zsh doesn’t need a theme.
ZSH_THEME=""

ENABLE_CORRECTION="true"
COMPLETION_WAITING_DOTS="true"

# Add wisely, as too many plugins slow down shell startup.
plugins=(brew copyfile git macos sudo)

# Completions for Homebrew packages (must be set before `compinit` runs)
[[ -n $HOMEBREW_PREFIX ]] && fpath=("$HOMEBREW_PREFIX/share/zsh/site-functions" $fpath)

if [[ -r $ZSH/oh-my-zsh.sh ]]; then
	source "$ZSH/oh-my-zsh.sh"
else
	autoload -Uz compinit && compinit
fi

###############################################################################
# Personal files                                                              #
###############################################################################

# * ~/.path can be used to extend `$PATH`.
# * ~/.extra can be used for other settings you don’t want to commit.
for file in ~/.path ~/.exports ~/.aliases ~/.functions ~/.extra; do
	[[ -r $file ]] && source "$file"
done
unset file

###############################################################################
# Tools (each one is skipped if it isn’t installed)                           #
###############################################################################

command -v starship > /dev/null && eval "$(starship init zsh)"

# `z` jumps to directories you visit often
command -v zoxide > /dev/null && eval "$(zoxide init zsh)"

# Ctrl+R history search, Ctrl+T file search and Alt+C directory search
command -v fzf > /dev/null && source <(fzf --zsh)

# Node versions. mise comes after fnm, so it wins if both manage Node.
command -v fnm > /dev/null && eval "$(fnm env --use-on-cd --shell zsh)"
command -v mise > /dev/null && eval "$(mise activate zsh)"

# Suggestions while typing, and syntax highlighting (this one has to come last)
if [[ -n $HOMEBREW_PREFIX ]]; then
	for file in zsh-autosuggestions/zsh-autosuggestions.zsh \
		zsh-syntax-highlighting/zsh-syntax-highlighting.zsh; do
		[[ -r $HOMEBREW_PREFIX/share/$file ]] && source "$HOMEBREW_PREFIX/share/$file"
	done
	unset file
fi
