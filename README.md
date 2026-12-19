# .dotfiles — `master` branch

Dotfiles for [Omarchy](https://omarchy.org/) (Arch + Hyprland).

> **Branches**
> - `i3` — Debian/Ubuntu + i3 + X11. Paired with [`dev`](https://github.com/gabrielforster/dev).
> - `master` — this branch. Arch + Hyprland + Wayland. Paired with [`my-omarchy`](https://github.com/gabrielforster/my-omarchy).
>
> They intentionally diverge rather than sharing a common base: the WM, the
> display server, the clipboard, the notification daemon and the launcher are
> all different, so most of the X11 config has no counterpart here.

## Overview

- neovim ([submodule](https://github.com/gabrielforster/nvim))
- zsh ([submodule](https://github.com/gabrielforster/zsh))
- hyprland — keybindings, input, autostart, window rules
- ghostty
- tmux
- herdr
- git
- glow
- personal scripts

### What is gone compared to `i3`

Omarchy ships Wayland-native replacements, so these are removed on this branch
rather than ported:

| Removed | Replaced by |
|---|---|
| `.config/i3` (submodule) | Hyprland — `.config/hypr/` |
| `.config/rofi/` | omarchy-menu (`SUPER+D`), which is also the app launcher |
| `.config/dunst/` | omarchy-shell notifications |

### What moved

Omarchy uses the XDG locations, so two files changed path:

| `i3` | `master` |
|---|---|
| `.tmux.conf` | `.config/tmux/tmux.conf` |
| `.gitconfig` | `.config/git/config` |

`.config/alacritty/` is kept — Omarchy supports alacritty as a terminal option
even though ghostty is the one in use.

## Setup

Run `./run configs` in [my-omarchy](https://github.com/gabrielforster/my-omarchy)
with GitHub SSH access. It installs this repository as a bare checkout at
`~/.dotfiles` with home as the work tree. Zsh and Neovim follow `master`.
The `i3` branch preserves the earlier X11 setup. The original `ubuntu` branch
remains available for historical checkouts.

## Usage

```bash
dotfiles status
dotfiles add <filename>
dotfiles add -u
```

Keep changes on the branch they belong to — a fix that applies to both
platforms can be cherry-picked across, but most will not.

## Notes

**`.config/hypr/*.lua` are user overrides, not forks of Omarchy's config.**
Omarchy loads `~/.config/hypr/*.lua` *after* its own defaults from
`/usr/share/omarchy/default/hypr/`, so these files only need to contain
differences. `bindings.lua` and `autostart.lua` are Omarchy's own
user-override templates and are safe to replace outright. `input.lua` and
`hyprland.lua` are Omarchy templates with a block added at one end — when
Omarchy changes those templates, re-merge rather than assuming this copy is
current.

**`bindings.lua` documents every collision.** The i3 keymap and Omarchy's
defaults overlap in several places; each `hl.unbind` in that file records what
was displaced and where the function moved, so a key that behaves unexpectedly
in six months is explainable without a git archaeology session.

**`monitors.lua` is deliberately not tracked.** Omarchy's installer generates
it from detected hardware, so it is machine-specific and would be wrong on any
other box.
