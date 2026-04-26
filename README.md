# Terminal Setup

Three layers to install, in order: **Ghostty → Oh My Zsh + Powerlevel10k + plugin → drop in the configs**.

Files in this folder:
- `ghostty-config` → goes to `~/.config/ghostty/config`
- `zshrc` → goes to `~/.zshrc`
- `p10k.zsh` → goes to `~/.p10k.zsh`

---

## Step 1 — Install Ghostty + Nerd Font

```sh
# Ghostty (the terminal)
brew install --cask ghostty

# JetBrainsMono Nerd Font (required — p10k uses these glyphs for icons/arrows)
brew install --cask font-jetbrains-mono-nerd-font
```

If you don't have Homebrew yet:
```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

## Step 2 — Install Oh My Zsh

```sh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

When it asks about replacing `.zshrc`, say yes — we'll overwrite it in step 5 anyway.

## Step 3 — Install Powerlevel10k theme

```sh
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
```

## Step 4 — Install zsh-autosuggestions plugin

```sh
git clone https://github.com/zsh-users/zsh-autosuggestions \
  ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
```

## Step 5 — Drop in the three config files

From inside this `terminal-setup` folder:

```sh
mkdir -p ~/.config/ghostty
cp ghostty-config ~/.config/ghostty/config
cp zshrc ~/.zshrc
cp p10k.zsh ~/.p10k.zsh
```

## Step 6 — Reload

```sh
source ~/.zshrc
```

Then quit and reopen Ghostty so the font + theme apply.

---

## What you'll get

- **Ghostty window**: Arcoiris colorscheme, JetBrainsMono Nerd Font @ 19pt, 90% opacity with blur
- **Prompt**: Powerlevel10k with git status, directory, time, etc. (whatever was configured in `p10k.zsh`)
- **Typing**: grey ghost-text suggestions from your shell history (zsh-autosuggestions) — press `→` to accept

## Troubleshooting

- **Prompt looks like broken boxes / question marks** → Nerd Font isn't installed or Ghostty isn't using it. Re-run step 1 and restart Ghostty.
- **`zsh-autosuggestions` plugin not found** → step 4 didn't run. Re-run it.
- **You want to tweak the prompt yourself** → run `p10k configure` to launch the wizard. It overwrites `~/.p10k.zsh`.
