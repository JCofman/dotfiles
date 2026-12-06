# Jacob’s dotfiles

My macOS setup for zsh. Forked from [Mathias Bynens’s dotfiles](https://github.com/mathiasbynens/dotfiles) and trimmed to what I use.

## Installation

**Warning:** This links files into your home folder. Read the scripts first, and don’t use them blindly.

```zsh
git clone https://github.com/JCofman/dotfiles.git ~/Documents/github/jcofman/dotfiles
cd ~/Documents/github/jcofman/dotfiles

./brew.sh               # 1. command-line tools, apps and oh-my-zsh
source bootstrap.sh     # 2. link the dotfiles into ~ (asks first; -f skips the questions)
./.macos                # 3. optional: macOS settings
```

`bootstrap.sh` creates symlinks, so editing `~/.zshrc` edits the file in this repository. Files that are in the way are moved to `~/.dotfiles-backup/<date>/`. It also asks for your name and email and stores them in `~/.gitconfig.local`, which is not part of the repository. To update, run `git pull`; run `source bootstrap.sh` again only if files were added.

## What’s in it

| File | What it does |
|---|---|
| `.zshrc` | zsh setup: oh-my-zsh, Starship, zoxide, fzf, fnm, mise |
| `.aliases`, `.functions`, `.exports` | shell shortcuts and environment |
| `.gitconfig` | Git aliases and defaults; name and email come from `~/.gitconfig.local` |
| `.tmux.conf`, `.vimrc` | tmux and Vim |
| `.config/ghostty/config`, `.config/starship.toml` | terminal and prompt |
| `brew.sh` | Homebrew packages and apps |
| `.macos` | a short list of macOS settings, including the fast key repeat |
| `MACOS.md` | what each setting of the original `.macos` did and why most were dropped |

## Your own settings

* `~/.path` is loaded first and can extend `$PATH`.
* `~/.extra` is loaded last. Use it for settings and secrets that must not be committed.
* `~/.gitconfig.local` overrides `.gitconfig`. For signed commits, put `[commit] gpgsign = true` and `[user] signingkey = …` there.

## Thanks to…

Mathias Bynens for the [original dotfiles](https://github.com/mathiasbynens/dotfiles) and everyone he credits there, in particular [Kevin Suttle](https://github.com/kevinSuttle/macOS-Defaults) for documenting the macOS defaults.
