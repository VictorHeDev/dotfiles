#!/usr/bin/env bash
# Ubuntu server setup script
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
echo "📍 Dotfiles directory: $DOTFILES_DIR"

# ===================== PACKAGE INSTALLATION =====================
echo "📦 Updating apt..."
sudo apt update

echo "📦 Installing core packages..."
sudo apt install -y \
    git \
    stow \
    zsh \
    curl \
    wget \
    jq \
    unzip \
    build-essential \
    ripgrep \
    fd-find \
    fzf \
    zsh-autosuggestions \
    zsh-syntax-highlighting

# Optional niceties that are not in every Ubuntu release's repos
sudo apt install -y bat eza || echo "⚠️  bat/eza not available via apt, skipping"

# Packages not in standard apt repos — install via alternative methods
# neovim (apt ships 0.9, the config needs >= 0.11)
if ! command -v nvim >/dev/null 2>&1 || [[ "$(nvim --version | head -1)" != *"v0.11"* ]]; then
    echo "📦 Installing neovim..."
    ARCH="$(uname -m)"
    case "$ARCH" in
        x86_64) NVIM_ASSET="nvim-linux-x86_64" ;;
        aarch64) NVIM_ASSET="nvim-linux-arm64" ;;
        *) echo "⚠️  Unsupported architecture $ARCH, skipping neovim"; NVIM_ASSET="" ;;
    esac
    if [[ -n "$NVIM_ASSET" ]]; then
        tmpdir="$(mktemp -d)"
        curl -sL "https://github.com/neovim/neovim/releases/latest/download/${NVIM_ASSET}.tar.gz" -o "$tmpdir/nvim.tar.gz"
        sudo tar -C /opt -xzf "$tmpdir/nvim.tar.gz"
        sudo ln -sf "/opt/${NVIM_ASSET}/bin/nvim" /usr/local/bin/nvim
        rm -rf "$tmpdir"
    fi
fi

# lazygit (x86_64)
if ! command -v lazygit >/dev/null 2>&1; then
    echo "📦 Installing lazygit..."
    LAZYGIT_VERSION="$(curl -s https://api.github.com/repos/jesseduffield/lazygit/releases/latest | jq -r '.tag_name' | tr -d v)"
    curl -sL "https://github.com/jesseduffield/lazygit/releases/download/v${LAZYGIT_VERSION}/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz" -o /tmp/lazygit.tar.gz
    sudo tar -C /usr/local/bin -xzf /tmp/lazygit.tar.gz lazygit
    rm /tmp/lazygit.tar.gz
fi

# github cli
if ! command -v gh >/dev/null 2>&1; then
    echo "📦 Installing gh..."
    sudo mkdir -p -m 755 /etc/apt/keyrings
    curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg >/dev/null
    sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list >/dev/null
    sudo apt update && sudo apt install -y gh
fi

# git-delta
if ! command -v delta >/dev/null 2>&1; then
    echo "📦 Installing git-delta..."
    DELTA_VERSION="$(curl -s https://api.github.com/repos/dandavison/delta/releases/latest | jq -r '.tag_name')"
    curl -sL "https://github.com/dandavison/delta/releases/download/${DELTA_VERSION}/git-delta_${DELTA_VERSION}_amd64.deb" -o /tmp/git-delta.deb
    sudo dpkg -i /tmp/git-delta.deb
    rm /tmp/git-delta.deb
fi

# starship prompt
if ! command -v starship >/dev/null 2>&1; then
    echo "📦 Installing starship..."
    curl -sS https://starship.rs/install.sh | sh -s -- --yes
fi

# zoxide
if ! command -v zoxide >/dev/null 2>&1; then
    echo "📦 Installing zoxide..."
    curl -sS https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | bash
fi

echo "✅ Package installation complete"

# ===================== DEFAULT SHELL =====================
if [[ "$SHELL" != "$(which zsh)" ]]; then
    echo "🐚 Setting zsh as default shell..."
    chsh -s "$(which zsh)"
fi

# ===================== DOTFILES =====================
echo "🔗 Setting up dotfiles with stow..."

STOW_DIR="$DOTFILES_DIR"
STOW_TARGET="$HOME"

cd "$STOW_DIR"

stow --dotfiles --target "$STOW_TARGET" aliases git ssh zsh bash vim nvim opencode

echo "✅ Core dotfiles stowed"

echo "Linux setup complete! Please restart your shell."
