# dotfiles

macOS development environment — zsh, git, a `Brewfile`, and an idempotent installer.

## Install

```bash
git clone git@github.com:itschunv/dotfiles.git ~/dotfiles
cd ~/dotfiles && ./install.sh
```

`install.sh` symlinks the configs into `$HOME`, backs up anything it would overwrite to
`~/.dotfiles_backup/<timestamp>/`, installs Homebrew if missing, and runs `brew bundle`.
Re-running is safe — already-linked files are skipped.

## Contents

| File | Purpose |
|------|---------|
| `zprofile` | Login shell — `PATH`, environment, version-manager init |
| `zshrc` | Interactive shell — aliases, functions, prompt |
| `gitconfig` | Git config and aliases |
| `gitignore_global` | Global ignore patterns |
| `Brewfile` | Homebrew formulae and casks (`brew bundle`) |
| `install.sh` | Symlink + bootstrap script |

## Language toolchains

Languages are isolated with per-language version managers rather than system installs:

| Language | Manager |
|----------|---------|
| Go | [goenv](https://github.com/go-nv/goenv) |
| Python | [pyenv](https://github.com/pyenv/pyenv) |
| Node | [nodenv](https://github.com/nodenv/nodenv) |
