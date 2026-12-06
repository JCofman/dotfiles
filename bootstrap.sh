#!/usr/bin/env zsh

# Link the dotfiles into your home folder. Run this from zsh:
#
#   source bootstrap.sh       asks before changing anything
#   source bootstrap.sh -f    doesn’t ask
#
# The files are symlinks, so editing ~/.zshrc edits the file in this repository.
# Files that already exist are moved to ~/.dotfiles-backup/<date>/, not deleted.

_dotfiles_link() {
	local repo="$1" force="$2" file src dst name email
	local backup="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

	if [[ $force != -f && $force != --force ]]; then
		print -n "This links the dotfiles into $HOME and backs up files that are in the way. Continue? (y/n) "
		read -r REPLY
		[[ $REPLY == [Yy] ]] || return 1
	fi

	git -C "$repo" pull --ff-only || print "Skipped \`git pull\`."

	# Ignore ~/.gitconfig here: if it is broken, the list would come back empty
	local -a files
	files=( ${(f)"$(GIT_CONFIG_GLOBAL=/dev/null git -C "$repo" ls-files)"} )
	if (( ${#files} == 0 )); then
		print -u2 "Could not list the files in $repo. Is it a Git repository?"
		return 1
	fi

	for file in $files; do
		# Files that belong to the repository, not to your home folder
		case $file in
			README.md|MACOS.md|LICENSE-MIT.txt|bootstrap.sh|brew.sh|.macos|*.gitkeep) continue ;;
		esac

		src="$repo/$file"
		dst="$HOME/$file"

		# Already linked
		[[ -L $dst && ${dst:A} == $src ]] && continue

		mkdir -p "${dst:h}"
		if [[ -e $dst || -L $dst ]]; then
			mkdir -p "$backup/${file:h}" && mv "$dst" "$backup/$file"
			print "backed up ~/$file"
		fi
		ln -s "$src" "$dst" && print "linked ~/$file"
	done

	# Folders Vim writes to (see ~/.vimrc)
	mkdir -p ~/.vim/{backups,swaps,undo}

	# Name and email for Git commits; they stay out of the repository
	if [[ ! -e ~/.gitconfig.local ]]; then
		if [[ $force != -f && $force != --force ]]; then
			read -r "name?Git name for commits (empty to skip): "
			read -r "email?Git email for commits: "
			if [[ -n $name && -n $email ]]; then
				printf '[user]\n\tname = %s\n\temail = %s\n' "$name" "$email" > ~/.gitconfig.local
			fi
		else
			print "Git name and email are not set. Create ~/.gitconfig.local with a [user] section."
		fi
	fi
}

_dotfiles_link "${${(%):-%x}:A:h}" "$1" && source ~/.zshrc
unset -f _dotfiles_link
