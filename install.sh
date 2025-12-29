#!/bin/bash
# =============================================================================
# Dotfiles Installation Script
# =============================================================================
# Usage: ./install.sh
#
# This script creates symlinks from ~ to dotfiles in this directory
# Run this on a new machine after cloning the repo
# =============================================================================

set -e  # Exit on error

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

echo "🚀 Installing dotfiles from $DOTFILES_DIR"
echo ""

# -----------------------------------------------------------------------------
# Helper functions
# -----------------------------------------------------------------------------
link_file() {
    local src="$1"
    local dest="$2"

    if [ -e "$dest" ] || [ -L "$dest" ]; then
        if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
            echo "  ✓ $dest already linked"
            return
        fi
        mkdir -p "$BACKUP_DIR"
        mv "$dest" "$BACKUP_DIR/"
        echo "  📦 Backed up existing $dest"
    fi

    ln -sf "$src" "$dest"
    echo "  ✓ Linked $dest"
}

# -----------------------------------------------------------------------------
# Create symlinks
# -----------------------------------------------------------------------------
echo "📁 Creating symlinks..."
link_file "$DOTFILES_DIR/zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/zprofile" "$HOME/.zprofile"
link_file "$DOTFILES_DIR/gitconfig" "$HOME/.gitconfig"
link_file "$DOTFILES_DIR/gitignore_global" "$HOME/.gitignore_global"
echo ""

# -----------------------------------------------------------------------------
# Install Homebrew (if not installed)
# -----------------------------------------------------------------------------
if ! command -v brew &> /dev/null; then
    echo "🍺 Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
else
    echo "🍺 Homebrew already installed"
fi
echo ""

# -----------------------------------------------------------------------------
# Install packages from Brewfile
# -----------------------------------------------------------------------------
if [ -f "$DOTFILES_DIR/Brewfile" ]; then
    echo "📦 Installing packages from Brewfile..."
    brew bundle --file="$DOTFILES_DIR/Brewfile" --no-lock
else
    echo "⚠️  No Brewfile found, skipping package installation"
fi
echo ""

# -----------------------------------------------------------------------------
# Install version managers
# -----------------------------------------------------------------------------
echo "🔧 Setting up version managers..."

# goenv
if [ ! -d "$HOME/.goenv" ]; then
    echo "  Installing goenv..."
    git clone https://github.com/go-nv/goenv.git ~/.goenv
else
    echo "  ✓ goenv already installed"
fi

# pyenv
if [ ! -d "$HOME/.pyenv" ]; then
    echo "  Installing pyenv..."
    curl https://pyenv.run | bash
else
    echo "  ✓ pyenv already installed"
fi

# nodenv
if [ ! -d "$HOME/.nodenv" ]; then
    echo "  Installing nodenv..."
    git clone https://github.com/nodenv/nodenv.git ~/.nodenv
    git clone https://github.com/nodenv/node-build.git ~/.nodenv/plugins/node-build
else
    echo "  ✓ nodenv already installed"
fi
echo ""

# -----------------------------------------------------------------------------
# Done
# -----------------------------------------------------------------------------
echo "✅ Dotfiles installed successfully!"
echo ""
echo "Next steps:"
echo "  1. Restart your terminal (or run: source ~/.zshrc)"
echo "  2. Install language versions:"
echo "     goenv install 1.24.9 && goenv global 1.24.9"
echo "     pyenv install 3.11.3 && pyenv global 3.11.3"
echo "     nodenv install 20.19.1 && nodenv global 20.19.1"
echo ""
if [ -d "$BACKUP_DIR" ]; then
    echo "📦 Backups saved to: $BACKUP_DIR"
fi
