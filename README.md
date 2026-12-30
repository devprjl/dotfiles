# dotfiles

My configs. The live files are symlinks into this repo, so editing a config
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

## Setup (Linux, Fedora with Hyprland)

Needs zsh, neovim, kitty, zed, eza, bat, fzf, fd, ripgrep, zoxide, mise, lazygit, git-delta
and the Iosevka Nerd Font Mono. Run from the repo folder, moving existing files out of the way first.

```sh
git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
for p in zsh-autosuggestions zsh-syntax-highlighting; do
  git clone --depth 1 https://github.com/zsh-users/$p ~/.oh-my-zsh/custom/plugins/$p
done
mkdir -p ~/.config/zed/themes
ln -s "$PWD/.zshrc" ~/
ln -s "$PWD/cmds" ~/.cmds
ln -s "$PWD"/{nvim,kitty} ~/.config/
ln -s "$PWD"/zed/{settings.json,keymap.json} ~/.config/zed/
ln -s "$PWD"/zed/themes/graphite-dark.json ~/.config/zed/themes/
```

Desktop configs, linked the same way:

```sh
mkdir -p ~/.config/dms ~/.config/systemd/user
ln -s "$PWD"/linux/{hypr,fuzzel,swappy,btop,bat,mise} ~/.config/
ln -s "$PWD"/linux/dms/* ~/.config/dms/
ln -s "$PWD"/linux/systemd/user/ollama.service ~/.config/systemd/user/
```

DMS edits its own settings, so its changes show up in `git status`. Skip `.zprofile`, it is
only for Homebrew on macOS.

## Contents

- Linked: zsh, git, nvim, zed, rex, mise, nope, tinycast, `cmds` (personal scripts)
- Linked on Linux: zsh, nvim, zed, kitty, `cmds`, and everything in `linux/`
- `linux/`: current Fedora desktop (hypr, dms, fuzzel, swappy, btop, bat, mise, ollama service)
- Not linked, kept from my older Omarchy setup: `hypr`, `alacritty`, `.tmux.conf`, `vscode`
- Window manager: [omniwm-config](https://github.com/devprjl/omniwm-config), a separate repo

This repo is public: keep secrets and work configs out of it.
