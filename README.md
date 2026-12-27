# My Dotfiles

![Linux](https://img.shields.io/badge/Linux-16324f?style=flat) ![Zsh](https://img.shields.io/badge/Zsh-126e65?style=flat) ![Stow](https://img.shields.io/badge/Stow-455a79?style=flat)

Personal Linux and Termux settings for Hyprland, Kitty, Neovim, tmux and Zsh.

## Getting started

Install GNU Stow and the tools you want to configure. From this directory, preview one package and resolve any conflicts before linking it.

```sh
stow --simulate --verbose --target="$HOME" nvim
stow --target="$HOME" nvim
```

Undo the links with `stow --delete --target="$HOME" nvim`. Review the scripts in `scripts/` before running them. The Zsh plugin installer preserves existing clones. SSH setup prompts for a passphrase and refuses to overwrite an existing key.
