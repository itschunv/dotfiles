# =============================================================================
# .zprofile - Login shell environment (runs once per session, before .zshrc)
# =============================================================================
# Purpose: Set up PATH and environment variables that only need to run once
# Order matters: Later entries take precedence in PATH
# =============================================================================

# -----------------------------------------------------------------------------
# 1. Homebrew (must be first - provides base tools)
# -----------------------------------------------------------------------------
eval "$(/opt/homebrew/bin/brew shellenv)"

# -----------------------------------------------------------------------------
# 2. Version Manager Shims (after Homebrew to override system binaries)
# -----------------------------------------------------------------------------
export GOENV_ROOT="$HOME/.goenv"
export PYENV_ROOT="$HOME/.pyenv"
export NODENV_ROOT="$HOME/.nodenv"

# Shims take precedence over Homebrew binaries
export PATH="$GOENV_ROOT/shims:$PYENV_ROOT/shims:$NODENV_ROOT/shims:$PATH"

# -----------------------------------------------------------------------------
# 3. Additional Tools
# -----------------------------------------------------------------------------
# OrbStack (Docker alternative)
[[ -f ~/.orbstack/shell/init.zsh ]] && source ~/.orbstack/shell/init.zsh
