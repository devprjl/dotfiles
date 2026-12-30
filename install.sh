#!/usr/bin/env bash
# Symlink the macOS configs in this repo into place. Safe to re-run.
# Anything already there is moved to ~/.dotfiles-backup/<timestamp>/ first.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
backup="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

link() { # link <path in repo> <path in $HOME>
  local src="$repo/$1" dst="$HOME/$2"
  [ -e "$src" ] || { echo "missing in repo: $1" >&2; exit 1; }
  if [ "$(readlink "$dst" || true)" = "$src" ]; then
    echo "ok      ~/$2"
    return
  fi
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mkdir -p "$backup/$(dirname "$2")"
    mv "$dst" "$backup/$2"
    echo "backup  ~/$2 -> $backup/$2"
  fi
  ln -s "$src" "$dst"
  echo "linked  ~/$2"
}

link .zshrc     .zshrc
link .zprofile  .zprofile
link .gitconfig .gitconfig
link cmds       .cmds

link nvim     .config/nvim
link rex      .config/rex
link mise     .config/mise
link nope     .config/nope
link tinycast .config/tinycast

# Zed and Claude keep private state next to their configs, so link single items only.
link zed/settings.json .config/zed/settings.json
link zed/keymap.json   .config/zed/keymap.json
link zed/themes        .config/zed/themes
link claude/CLAUDE.md               .claude/CLAUDE.md
link claude/agents/deep-reviewer.md .claude/agents/deep-reviewer.md
link claude/skills/deep-review      .claude/skills/deep-review
