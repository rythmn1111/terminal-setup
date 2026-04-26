#!/bin/bash
# One-shot installer — runs steps 1-5 from SETUP.md.
# Run from inside the terminal-setup folder: bash install.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Checking Homebrew..."
if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew not found. Installing..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

echo "==> Installing Ghostty + JetBrainsMono Nerd Font..."
brew install --cask ghostty || true
brew install --cask font-jetbrains-mono-nerd-font || true

echo "==> Installing Oh My Zsh..."
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

echo "==> Installing Powerlevel10k..."
if [ ! -d "$ZSH_CUSTOM/themes/powerlevel10k" ]; then
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k"
fi

echo "==> Installing zsh-autosuggestions..."
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
  git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi

echo "==> Copying config files..."
mkdir -p "$HOME/.config/ghostty"
cp "$SCRIPT_DIR/ghostty-config" "$HOME/.config/ghostty/config"
cp "$SCRIPT_DIR/zshrc" "$HOME/.zshrc"
cp "$SCRIPT_DIR/p10k.zsh" "$HOME/.p10k.zsh"

echo ""
echo "Done. Quit and reopen Ghostty to see the changes."
