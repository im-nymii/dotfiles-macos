# macOS Dotfiles

Dotfiles for my macOS setup, managed with GNU Stow.

<img src="desktop.png">

## What This Repo Covers

- `zsh` shell config and aliases
- `bat`
- `btop`
- `borders`
- `fastfetch`
- `fsh`
- `sketchybar2`
- `skhd`
- `starship`
- `wezterm`
- `yabai`
- `yazi`
- `yt-dlp`
- home-level files kept under the `~` package

## Requirements

Install the macOS command line tools and Homebrew first:

```bash
xcode-select --install
```

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Then install the tools used by this setup:

```bash
brew install \
	git wget gcc fd fzf ripgrep eza neovim tmux starship \
	zsh-fast-syntax-highlighting yazi yt-dlp stow bat btop \
	zoxide fastfetch sketchybar koekeishiya/formulae/skhd \
	koekeishiya/formulae/yabai

brew install --cask wezterm firefox alt-tab
```

## Install With Stow

This repository is meant to be stowed into your home directory. From the repo root:

```bash
git clone https://github.com/im-nymii/dotfiles-macos.git
cd dotfiles-macos
```

Dry-run the packages you want:

```bash
stow -n -v -t ~ bat borders fastfetch fsh sketchybar2 skhd starship wezterm yabai yazi yt-dlp zsh
```

If the dry-run looks good, run the same command without `-n`:

```bash
stow -v -t ~ bat borders fastfetch fsh sketchybar2 skhd starship wezterm yabai yazi yt-dlp zsh
```

If you also want the home-scaffolding package stored in `~`, stow it separately with quotes:

```bash
stow -v -t ~ "~"
```

## After Stowing

- Restart your shell so the `zsh` config is picked up.
- Start or reload the services you use, such as `yabai`, `skhd`, and `sketchybar`.
- Log out and back in if a LaunchAgent needs to be loaded again.

## Notes

- The repo layout is organized for GNU Stow, so each top-level directory is a package.
- The `~` package is only for files that should live directly under your home directory.
- Remove a package with `stow -D -t ~ <package>`.
