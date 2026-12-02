#!/usr/bin/env bash
set -euo pipefail

echo "Installing Homebrew packages from brew/Brewfile.core"
brew bundle --file "$(dirname "$0")/brew/Brewfile.core"
