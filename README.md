# Omarchy + T3 Code

Laptop snapshot, 2026-12-25. Start with [the setup guide](RESTORE.md). It covers the desktop, shell, editor, plugins, package history, T3 and agent settings. The [reference files](reference/) are for comparison and selective import. They are excluded from both restore and Stow.

## Inspect first

```bash
git clone --single-branch --branch setup/omarchy-t3-2026-12 https://github.com/mohak34/dotfiles.git ~/dotfiles
cd ~/dotfiles
./scripts/restore-configs.sh --dry-run
```

Use a new directory if `~/dotfiles` exists. Compare the listed paths before writing anything. On an existing install, merge individual changes. The restore replaces whole files including shell startup files and Hyprland configuration. Back up any local settings separately and retain a working terminal.

## Optional desktop restore

```bash
./scripts/restore-configs.sh
```

Existing files go to `~/.config-backups/dotfiles-<timestamp>-<pid>/`. Linked destinations are skipped. Review `hyprctl configerrors`, then log out and back in. For rollback, copy the affected files from that backup to their original relative paths and review newly created files separately.

`scripts/setup-apps.sh` is an alternative interactive chain for a fresh Omarchy install. Its first step can remove **all local Omarchy web apps**, including custom ones, and five packages. Decline that step to keep them. The remaining prompts cover a small app set, the desktop restore, GTK cursor, Geist fonts and cursor environment.

Configure mise, T3, editor, agent rules, Omarchy widgets and hardware separately using the guide. Existing credentials, permissions, hardware profiles and accounts belong to the destination owner.
