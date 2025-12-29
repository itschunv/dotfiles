# 🛠 Dotfiles

Personal dotfiles for macOS development environment.

## Quick Start

```bash
# Clone the repo
git clone git@github.com:itschunv/dotfiles.git ~/dotfiles

# Run the installer
cd ~/dotfiles && ./install.sh
```

## What's Included

| File | Purpose |
|------|---------|
| `zprofile` | Login shell setup (PATH, environment variables) |
| `zshrc` | Interactive shell config (aliases, functions, prompt) |
| `gitconfig` | Git configuration and aliases |
| `gitignore_global` | Global gitignore patterns |
| `Brewfile` | Homebrew packages and casks |
| `install.sh` | Automated setup script |

## Version Managers

This setup uses version managers for language isolation:

| Language | Manager | Config File |
|----------|---------|-------------|
| Go | [goenv](https://github.com/go-nv/goenv) | `.goenv/version` |
| Python | [pyenv](https://github.com/pyenv/pyenv) | `.python-version` |
| Node.js | [nodenv](https://github.com/nodenv/nodenv) | `.node-version` |

### Install Language Versions

```bash
# Go
goenv install 1.24.9
goenv global 1.24.9

# Python
pyenv install 3.11.3
pyenv global 3.11.3

# Node.js
nodenv install 20.19.1
nodenv global 20.19.1
```

## Useful Commands

```bash
# Check all versions
versions

# Quick project navigation (defined in .zshrc)
proj be     # → Go backend
proj py     # → Python service
proj fe     # → Frontend (Next.js)

# Reload shell config
reload

# Edit configs
zshrc       # Edit .zshrc
zprofile    # Edit .zprofile
```

## Shell Structure

```
~/.zprofile          # Runs once per login session
    ↓
    └── Sets PATH, Homebrew, version manager shims

~/.zshrc             # Runs for each interactive shell
    ↓
    └── Oh My Zsh, aliases, functions, completions

~/.zshrc.local       # (Optional) Machine-specific overrides
```

## Adding New Packages

```bash
# Add a package
brew install <package>

# Update Brewfile
brew bundle dump --file=~/dotfiles/Brewfile --force

# Commit changes
cd ~/dotfiles && git add Brewfile && git commit -m "Add <package>"
```

## Local Overrides

For machine-specific settings or secrets, create `~/.zshrc.local`:

```bash
# Example ~/.zshrc.local
export SECRET_API_KEY="xxx"
export WORK_EMAIL="work@company.com"
```

This file is gitignored and won't be committed.

## License

MIT
