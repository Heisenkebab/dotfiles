# My Arch dotfiles

Managed with [chezmoi](https://www.chezmoi.io).

| Category | Tool |
|---|---|
| Window manager | [niri](https://github.com/niri-wm/niri) |
| Desktop shell and launcher | [Noctalia](https://github.com/noctalia-dev/noctalia) |
| Shell | [Zsh](https://www.zsh.org) |
| Prompt | [Starship](https://starship.rs) |
| Terminal | [Ghostty](https://github.com/ghostty-org/ghostty) |
| Multiplexer | [tmux](https://github.com/tmux/tmux) |
| Editor | [Neovim](https://github.com/neovim/neovim) |
| File manager | [Nautilus](https://gitlab.gnome.org/GNOME/nautilus) |
| Text expander | [espanso](https://espanso.org) |
| System info | [fastfetch](https://github.com/fastfetch-cli/fastfetch) |
| Font | [JetBrainsMono Nerd Font](https://github.com/ryanoasis/nerd-fonts) |

The Zsh config is not in this repo yet.

## Install

Requirements:

- Arch Linux
- the [BlackArch](https://blackarch.org/downloads.html) repository, for the security tools
- [paru](https://github.com/Morganamilo/paru), for the AUR packages (BlackArch also ships it)

```sh
sudo pacman -S --needed git chezmoi paru
chezmoi init Heisenkebab/dotfiles
cd ~/.local/share/chezmoi

# Review packages.txt first: it includes hardware and boot packages
# such as amd-ucode, limine and btrfs-progs.
paru -S --needed - < packages.txt

chezmoi diff    # review the changes
chezmoi apply
```

## Update the package list

[`packages.txt`](packages.txt) lists every explicitly installed package. Dependencies are left out.

```sh
pacman -Qqe | grep -vx paru-debug > ~/.local/share/chezmoi/packages.txt
```

## Credits

Wallpaper: [wallhaven.cc/w/e8r7wk](https://wallhaven.cc/w/e8r7wk)
