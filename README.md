# dotfiles

My configs. On macOS the live files are symlinks into this repo, so editing a config
edits the repo: commit and push to save it.

## Setup (macOS)

```sh
git clone git@github.com:devprjl/dotfiles.git ~/Code/github/dotfiles
cd ~/Code/github/dotfiles
brew bundle      # apps and CLI tools from Brewfile

# Symlinks. Move any existing file or folder out of the way first.
mkdir -p ~/.config/zed
ln -s "$PWD"/{.zshrc,.zprofile,.gitconfig} ~/
ln -s "$PWD/cmds" ~/.cmds
ln -s "$PWD"/{nvim,rex,mise,nope,tinycast} ~/.config/
ln -s "$PWD"/zed/{settings.json,keymap.json,themes} ~/.config/zed/
```

The shell also needs [Oh My Zsh](https://ohmyz.sh) with the `zsh-autosuggestions` and
`zsh-syntax-highlighting` plugins. Don't move the repo after linking, or the links break.

Refresh the package list with `brew bundle dump --tap --formula --cask --file=Brewfile --force`.

## Contents

- Linked: zsh, git, nvim, zed, rex, mise, nope, tinycast, `cmds` (personal scripts)
- Not linked, kept from my Linux setup: `hypr`, `alacritty`, `.tmux.conf`, `vscode`
- Window manager: [omniwm-config](https://github.com/devprjl/omniwm-config), a separate repo

This repo is public: keep secrets and work configs out of it.
