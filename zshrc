# =============================================================================
# .zshrc - Interactive shell configuration
# =============================================================================
# Purpose: Configure interactive shell features (completions, aliases, prompt)
# Note: PATH and env vars are set in .zprofile (runs before this)
# =============================================================================

# -----------------------------------------------------------------------------
# 1. Oh My Zsh
# -----------------------------------------------------------------------------
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"

# Plugins - keep minimal for fast startup
# To add autosuggestions: brew install zsh-autosuggestions && echo "source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh" >> ~/.zshrc.local
plugins=(
  git                    # Git aliases and completions
  docker                 # Docker completions
)

# Disable auto-update prompts (update manually with: omz update)
zstyle ':omz:update' mode reminder

source $ZSH/oh-my-zsh.sh

# -----------------------------------------------------------------------------
# 2. Version Managers (full init - shims already in PATH via .zprofile)
# -----------------------------------------------------------------------------
# Go
export GOENV_ROOT="$HOME/.goenv"
eval "$(goenv init -)"
export GOPATH="$HOME/go"
export PATH="$PATH:$GOPATH/bin"

# Python
export PYENV_ROOT="$HOME/.pyenv"
eval "$(pyenv init -)"

# Node
export NODENV_ROOT="$HOME/.nodenv"
eval "$(nodenv init -)"

# -----------------------------------------------------------------------------
# 3. Additional PATH (order: first = highest priority)
# -----------------------------------------------------------------------------
typeset -U PATH  # Remove duplicates from PATH

export PATH="/Users/trung/.local/bin:$PATH"
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"
export PATH="/opt/homebrew/opt/mysql@8.4/bin:$PATH"

# -----------------------------------------------------------------------------
# 4. Environment Variables
# -----------------------------------------------------------------------------
export EDITOR="code --wait"
export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"

# HDF5 (cached - don't run brew every shell)
export HDF5_DIR="/opt/homebrew/opt/hdf5"

# Credentials (consider using a secrets manager instead)
export GOOGLE_WORKSPACE_CLIENT_SECRET="/Users/trung/Library/CloudStorage/GoogleDrive-trungvu.inside@gmail.com/My Drive/Works/HQ/.claude/credentials/client_secret_968415218731-b6l4dq9d54fdr5p3ofu5fjti919o9530.apps.googleusercontent.com.json"

# -----------------------------------------------------------------------------
# 5. Aliases
# -----------------------------------------------------------------------------
# Navigation
alias ..="cd .."
alias ...="cd ../.."
alias ll="ls -lah"

# Git (beyond oh-my-zsh)
alias gs="git status"
alias gp="git pull"
alias gpu="git push"
alias gc="git commit"
alias gco="git checkout"
alias gd="git diff"
alias gl="git log --oneline -20"

# Development
alias dc="docker compose"
alias k="kubectl"
alias tf="terraform"

# Task Master
alias tm="task-master"
alias taskmaster="task-master"

# Quick edits
alias zshrc="$EDITOR ~/.zshrc"
alias zprofile="$EDITOR ~/.zprofile"
alias reload="source ~/.zshrc && echo 'Reloaded .zshrc'"

# -----------------------------------------------------------------------------
# 6. Functions
# -----------------------------------------------------------------------------
# Create directory and cd into it
mkcd() { mkdir -p "$1" && cd "$1"; }

# Quick project navigation
proj() {
  local base="/Users/trung/Library/CloudStorage/GoogleDrive-hello@journely.me/My Drive/Journely/2.Execution/Product/Code"
  case "$1" in
    be)      cd "$base/services/journely-be" ;;
    py)      cd "$base/services/journely" ;;
    gw)      cd "$base/services/gateway" ;;
    trade)   cd "$base/services/trading-gateway" ;;
    fe)      cd "$base/apps/journely" ;;
    sso)     cd "$base/apps/sso" ;;
    *)       cd "$base" ;;
  esac
}

# Show current versions of all tools
versions() {
  echo "Go:     $(go version 2>/dev/null | awk '{print $3}')"
  echo "Python: $(python --version 2>/dev/null | awk '{print $2}')"
  echo "Node:   $(node --version 2>/dev/null)"
  echo "npm:    $(npm --version 2>/dev/null)"
}

# -----------------------------------------------------------------------------
# 7. Shell Options
# -----------------------------------------------------------------------------
setopt AUTO_CD              # cd by typing directory name
setopt CORRECT              # Spell correction for commands
setopt HIST_IGNORE_DUPS     # Don't record duplicate commands
setopt SHARE_HISTORY        # Share history between sessions
setopt EXTENDED_HISTORY     # Add timestamps to history

# -----------------------------------------------------------------------------
# 8. Local overrides (not tracked in git)
# -----------------------------------------------------------------------------
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
