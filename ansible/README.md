# Installing with Ansible

Two desktops, one shared base. Run these on a fresh system, after cloning the repo.

| What you want | Command | Supported |
|---|---|---|
| Common tools + **i3** (X11) | `ansible-playbook playbooks/i3.yml -K` | Arch, Debian/Ubuntu |
| Common tools + **Hyprland** (Wayland) | `ansible-playbook playbooks/hyprland.yml -K` | Arch |
| Common tools only | `ansible-playbook playbooks/common.yml -K` | Arch, Debian/Ubuntu |

From the repository root the same are `make i3`, `make hyprland` and `make common`.
Both desktops can live on one machine: run both, then pick the session on the login screen.

## Bootstrap

```bash
# Arch
sudo pacman -S --needed ansible git make
# Debian / Ubuntu
sudo apt install ansible git make
```

`ansible` (not `ansible-core`) is needed for the pacman module.

## What each part installs

| Role (tag) | Part of | Contents |
|---|---|---|
| `apps` | common | Thunar as file manager, notifications, password dialog, audio tools, uv/uvx |
| `shell` | common | zsh, oh-my-zsh and plugins, tmux and plugins, fzf, neovim, scripts |
| `ssh` | common | OpenSSH, ssh-agent, KeePassXC, rclone |
| `kitty` | common | kitty config, JetBrains Mono Nerd Font |
| `yazi` | common | keymap (package on Arch only) |
| `claude` | common | Claude Code settings (not Claude Code itself) |
| `android` | common | scrcpy |
| `docker` | common | Docker Engine, Compose, Buildx; adds you to the `docker` group (root-equivalent) |
| `i3` | i3 | Xorg, i3, polybar, picom, rofi, feh, flameshot, raise-terminal, login screen |
| `hyprland` | hyprland | Hyprland, waybar, dunst, hyprlauncher, wofi, audio, network, login screen |

Run only some parts with `--tags`, for example `--tags shell,kitty`.
Preview changes with `--check --diff` (or `make check-i3`, `make check-hyprland`).

## Manual steps

- **Keyboard:** pick your layout in the OS installer so the login screen uses it.
- **GPU drivers:** left to the OS installer.
- **Debian:** install the JetBrains Mono Nerd Font and yazi by hand (not in apt).
- **Login screen (Debian):** use the one your distribution ships.
- **Power menu (i3):** works with plain rofi; see `i3/rofi/README.md` for the fancier menus.

## SSH keys with KeePass

1. `rclone config`: add a Google Drive remote named `gdrive`.
2. `keepass-sync --resync` downloads the database to `~/KeePass` (folder `KeePass` on Drive; see the script to change it).
3. Open it in KeePassXC. For each key, make an entry whose password is the key's passphrase, attach the private key, and in its **SSH Agent** tab select it and tick "add on unlock".
4. Put your servers in `~/.ssh/config.local`.

Run `keepass-sync` after changing the database. It does not run automatically.

## Notes

- Files are copied, not symlinked: edit them in this repository and run the playbook again.
- `.zshrc`, `.tmux.conf`, window manager, rofi and Claude settings are backed up before being replaced.
- `i3/hdmi-work-layout.sh` is specific to one laptop + monitor pair.
