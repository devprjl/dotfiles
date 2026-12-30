# dotfiles

My configs. On macOS the live files are symlinks into this repo, so editing a config
edits the repo: commit and push to save it.

## Setup (macOS)

```sh
git clone https://github.com/devprjl/dotfiles ~/github/dotfiles
cd ~/github/dotfiles
brew bundle      # apps and CLI tools from Brewfile
./install.sh     # symlinks; existing files are moved to ~/.dotfiles-backup/
```

The shell also needs [Oh My Zsh](https://ohmyz.sh) with the `zsh-autosuggestions` and
`zsh-syntax-highlighting` plugins. Don't move the repo after linking; if you do, re-run `install.sh`.

To track a new config, move it into the repo, add a `link` line to `install.sh` and run it.
Refresh the package list with `brew bundle dump --tap --formula --cask --file=Brewfile --force`.

## Contents

- Linked by `install.sh`: zsh, git, nvim, zed, rex, mise, nope, tinycast, Claude Code rules, `cmds` (personal scripts)
- Not linked, kept from my Linux setup: `hypr`, `alacritty`, `.tmux.conf`, `vscode`
- Window manager: [omniwm-config](https://github.com/devprjl/omniwm-config), a separate repo

This repo is public: keep secrets and work configs out of it.
