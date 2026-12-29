<div align="center">

# 🌅 dotfiles

**My Linux desktop, tuned to the keystroke.**

A reproducible setup for two desktops, **i3** and **Hyprland**, sharing one shell and terminal base —
installable on a fresh machine with Ansible.

<img src="screenshots/desktop-1.webp" alt="i3 desktop" width="100%" />

![i3](https://img.shields.io/badge/i3-wm-1793D1?style=flat-square&logo=i3&logoColor=white)
![Polybar](https://img.shields.io/badge/Polybar-status%20bar-222222?style=flat-square)
![picom](https://img.shields.io/badge/picom-compositor-5E81AC?style=flat-square)
![kitty](https://img.shields.io/badge/kitty-terminal-71BEF2?style=flat-square)
![zsh](https://img.shields.io/badge/zsh-oh--my--zsh-4EAA25?style=flat-square&logo=gnu-bash&logoColor=white)
![Neovim](https://img.shields.io/badge/Neovim-editor-57A143?style=flat-square&logo=neovim&logoColor=white)
![tmux](https://img.shields.io/badge/tmux-multiplexer-1BB91F?style=flat-square&logo=tmux&logoColor=white)
![Ansible](https://img.shields.io/badge/Ansible-automated-EE0000?style=flat-square&logo=ansible&logoColor=white)

</div>

---

## ✨ Showcase

#### Editor — Neovim + Telescope, working on a rofi theme installer
<img src="screenshots/nvim-rofi.webp" alt="Neovim editing a bash script with the file tree open" width="100%" />

#### Dual-monitor desktop
<table>
  <tr>
    <td><img src="screenshots/desktop-1.webp" alt="Primary monitor" /></td>
    <td><img src="screenshots/desktop-2.webp" alt="Secondary monitor" /></td>
  </tr>
</table>

---

## 🧰 What's inside

| Folder | Used by | Contents |
|--------|---------|----------|
| [`common/`](common/) | both | zsh + oh-my-zsh, tmux, kitty, yazi, Claude Code settings, scripts, terminal themes |
| [`i3/`](i3/) | i3 (X11) | i3 config, Polybar, picom, rofi, raise-terminal |
| [`hyprland/`](hyprland/) | Hyprland (Wayland) | Hyprland config with the same shortcuts as i3, on the Super key |
| [`ansible/`](ansible/) | installer | `common.yml`, `i3.yml`, `hyprland.yml` |

---

## 🚀 Installation

```bash
make i3          # shared tools + i3        (Arch, Debian/Ubuntu)
make hyprland    # shared tools + Hyprland  (Arch)
make common      # shared tools only
```

Prerequisites and details are in [`ansible/README.md`](ansible/README.md).

---

<div align="center">
<sub>Built for a fast, distraction-free, keyboard-first workflow. Steal anything you like. 🐧</sub>
</div>
