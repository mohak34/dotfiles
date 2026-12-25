# Reproduce the laptop

Source: live Omarchy 4.6.2-1 (package and `omarchy version`), Hyprland 0.57.2-12.1, x86-64, 2026-12-25. This assumes a working Omarchy 4 session. Stop if the destination uses another compositor or an older config format. Use the owner's account, Git identity, hardware and provider logins. Ask before removing software, changing defaults or granting access.

## 1. Compare packages before installing

Run `omarchy version`, `omarchy commands`, `hyprctl monitors all`, `hyprctl devices`, `pacman -Qqe`, `pacman -Qqm` and `mise ls --current`. Record the original defaults. Back up each destination before editing, including shell startup files and GTK choices. Keep all changes under the user's home except approved system changes. Never edit `/usr/share/omarchy`.

The source has 254 explicit packages. This guide keeps the working desktop and development tools. Games, test installs, personal apps, old toolchains and dependency churn are omitted. Check availability locally: distribution packages can move between repositories.

The available log starts October 1. Only the following five removals are encoded as the personal cleanup in `scripts/apps-remove.sh`: **Obsidian, Kdenlive, OBS Studio, Moonlight Qt, Pinta**. The log confirms all five. Zero Omarchy web-app launchers remain in the user's applications directory. Keep custom launchers unless the owner approves their removal. The stock templates include chat, streaming, Google services and social sites. Removing launchers leaves native apps and Tailscale intact.

Other logged changes include removing Cursor, Voxtype, Evince, Nautilus/Sushi, imv, mpv-mpris, OpenCode Desktop and both T3 packages. Some were migrations. Current replacements include Folio, Papers, Omaview, Hex, the OpenCode CLI and T3 AppImage. Chrome, Plain and Superwhisper are absent from the installed set; absence alone does not establish a removal. Leave these choices to the owner.

Start with the short lists in `scripts/apps-repo.sh` and `scripts/apps-aur.sh`. Check `pacman -Si` first; use `omarchy pkg add` for available packages and `omarchy pkg aur add` for reviewed AUR builds. Check `neovim`, `mise-bin`, `zsh-syntax-highlighting`, `wl-clipboard`, `fd`, `bat`, `eza`, `herdr` and the selected agent tools separately. Skip anything already provided. Optional: Helium for browser automation, Hex for dictation, Zed as a GUI editor.

## 2. Desktop

Inspect `./scripts/restore-configs.sh --dry-run`. Each package mirrors paths relative to home. Merge `hypr/`, `workspace-layouts/`, `environment/`, `uwsm/`, `fontconfig/`, `ghostty/`, `herdr/`, `tmux/` and `shell/` or use the prompted restore on a fresh machine. Preserve the local monitor file and adapt the touchpad name in `input.lua` using `hyprctl devices`. The optional hyprmoncfg file loads last. Regenerate it locally.

After installing the corresponding apps, apply the choices the owner wants:

```sh
omarchy theme set solitude
omarchy default browser zen
omarchy default terminal ghostty
omarchy default editor nvim
omarchy default dictation hex
./scripts/cursor-gtk.sh
./scripts/fonts-gtk.sh
./scripts/cursor-env.sh
```

- Solitude dark, Aether wallpaper `wallhaven-r7vd3j.jpg` (supply a local image), Bibata Modern Ice 24, GTK Geist 11 / documents 12 / monospace Adwaita Mono 11. Geist Mono and Serif variable packages also installed. Shell base size 14. Night light off.
- Merge [shell.json](reference/omarchy/shell.json) and [shell.toml](reference/omarchy/shell.toml) into `~/.config/omarchy/` after selecting plugins. Re-select world clock cities locally. Opaque bottom bar, right dock off, screensaver 150 s, lock 300 s. The bar layout contains widget IDs even with an empty `plugins` array. Drop entries for skipped hardware.
- Dwindle by default, scrolling on workspace 5, width 0.49, presets 0.2/0.5/0.8/1.0, fit method 1. Gaps 0, border 1. Caps = Ctrl, flat acceleration, natural touchpad scroll, touchpad sensitivity 1. Three fingers switch workspaces, four left/right focus right/left. Helium cannot take focus on activation.
- Super+Q closes, Super+A opens apps, Super+Period widens columns, add Shift to narrow. Super+Ctrl+Escape turns off display and keyboard lights **without locking**; add Shift to restore keyboard lighting. `bindings.lua` lists 16 disabled app shortcuts. Compare with the installed `omarchy menu keybindings --print` before unbinding.
- The live dual-display profile used scale 1, 2560×1440 at 165 and 143.97 Hz, VRR off. See [example display rules](reference/omarchy/displays.lua). Select supported modes locally. The hyprmoncfg profile owns scaling via Super+Slash and Super+Alt+Slash.
- Observed runtime: US keyboard, 6 px rounding, animations on, blur off, active/inactive opacity 1, `hyprbars` 1.0 loaded with 30 px height. Omarchy supplies its titlebar integration. The session had two Super+Q close handlers and both Select All and Apps on Super+A. This copy uses `o.rebind` for a single action per key. Keep the local `autostart.lua` supplied by Omarchy.
- No extra Hyprland autostart. XDG autostart hides Fcitx5, print applet and Limine snapshot notifier. Preserve local input methods.

### External widgets

Inspect the linked revisions and their requirements before enabling. These were installed and placed on the bar. Only enable widgets that match the destination.

| Widget | Checked source | Setup |
| --- | --- | --- |
| `crmne.hyprmoncfg` 2.15.0 | [source](https://github.com/crmne/omarchy-hyprmoncfg/tree/0dfa8528d199df2041ad3d9435b0b7ad7512a87c) | Install `hyprmoncfg-bin` and create a local profile. |
| `mohak34.momentum` 0.1.0 | [source](https://github.com/mohak34/omarchy-momentum/tree/43d590f7240e6227d4e2ea1598cb3cd2c5e5d969) | Momentum 4 via Bluetooth; resume after calls enabled. |
| `mohak34.wiz` 0.1.0 | [source](https://github.com/mohak34/omarchy-wiz/tree/324317c0626dce8ea8ce2e386b55491adb643b68) | WiZ local control; review LAN permissions with the owner. |

```sh
omarchy plugin add https://github.com/crmne/omarchy-hyprmoncfg.git --enable
omarchy plugin add https://github.com/mohak34/omarchy-momentum.git --enable
omarchy plugin add https://github.com/mohak34/omarchy-wiz.git --enable
```

These commands follow upstream. Compare current manifests to the table. Theme hooks observed: OWE refresh, Omazed, Spotifast. Only retain hooks for installed apps.

## 3. Shell and editors

Bash starts Zsh for top-level interactive shells. `omarchy-zsh` loads zoptions, shared aliases, functions, syntax highlighting, mise, Starship, zoxide and fzf. Inspect `shell/.zshrc` before adopting aliases: `tks` kills the tmux server and `gpm` pushes main. Cargo, Android SDK and Vite+ are optional. The prompt shows the full path, branch and dirty state. Ghostty uses JetBrainsMono Nerd Font bold 11, block cursor, selection clipboard, no titlebar, epoll, Alt+digits unbound. tmux uses Ctrl+S or Ctrl+B, Vi copy, mouse, 50k history, Alt+digits for windows and Ctrl+H/J/K/L for panes. No tmux plugins. Herdr copies the navigation with system toasts and update checks off.

Neovim 0.12.6 uses a standalone [config](https://github.com/mohak34/nvim/tree/4ffb7cd5c92f834fbf79124084d9a90b1bfb3aec). Skip the older submodule. For a new install, only if the directory is absent:

```sh
git clone https://github.com/mohak34/nvim.git ~/.config/nvim
git -C ~/.config/nvim switch --detach 4ffb7cd5c92f834fbf79124084d9a90b1bfb3aec
cp system/nvim/supermaven.lua ~/.config/nvim/lua/custom/plugins/supermaven.lua
cp reference/lazy-lock.json ~/.config/nvim/
```

Review plugin code before first launch. Run `:Lazy restore`, `:Mason` and `:checkhealth`. The [36-plugin lock](reference/lazy-lock.json) and disabled Supermaven are the two local changes. Kanagawa active, Space leader, Oil on `-`, Harpoon on leader+a and Ctrl+E, LazyGit on leader+lg, leader+f formats, OSC 52 over SSH. Check LSPs for HTML/CSS, TS, Tailwind, Svelte, Emmet, JSON/YAML, Marksman, Taplo, clangd, gopls, Ruff, ty, rust-analyzer, jdtls, Bash and Lua. Conform formats on save except C/C++; ShellCheck runs through nvim-lint.

Zed: Omazed, project panel left, HTML extension. Keep project trust prompts.

## 4. T3 Code and agents

1. Compare `mise/.config/mise/config.toml` with the owner's global mise file. Merge accepted tools, then `mise install` and `mise ls --current`. Observed Bun 1.5.0, Go 1.27.5, Node 26.14.0, uv 0.12.21, OpenCode 2.6.7. Keep `allow_builds` scoped to `@opencode/cli` for postinstall. Some entries track latest. Claude Code, Codex and GitHub CLI came from system packages, independent of mise. Antigravity desktop and `agy` CLI were present.
2. Inspect `omarchy install ai t3 code --help` and the installed `omarchy-install-ai-t3-code` script. On this release `omarchy install ai t3 code nightly --no-launch` installs the self-updating AppImage, publishes the Omarchy theme and **drops `t3code-bin` and `t3code-nightly-bin`**. Obtain approval for that migration. Launch the desktop app normally. Keep one owner of the T3 data directory; the standalone desktop service was disabled. Live server build `0.1.18-nightly.20261223.6683`.
3. Use [T3 settings](reference/t3/) as a checklist. Reproduce selected preferences in the application. `settings.json` covers server behavior, `client-settings.json` UI, `desktop-settings.json` updates, `keybindings.json` all 102 bindings including defaults and context clauses. `omarchy.json` is a generated theme example; prefer the installed theme sync. Never replace the entire user data directory. Device access, automatic resume, delete confirmations and ignoring whitespace in diffs deserve explicit review.
4. Configure OpenCode, Codex (existing setup), Claude and Antigravity with the owner's credentials. Check the available models before selecting the reference default and fallback. `omarchy default agent opencode` also launches it. [OpenCode V2](https://opencode.ai/docs/config/) uses `update: "disable"` for the older `autoupdate: false` preference. Merge [CLI](reference/agents/opencode-cli.json) and [Claude](reference/agents/claude-settings.json) choices by field. Preserve existing deny rules. Reconnect integrations individually.
5. Confirm each selected provider can open a new thread and answer a read-only question. Test Ctrl+Tab, Ctrl+Shift+comma/period, the terminal and the theme. Inspect `hyprctl configerrors`, `omarchy hyprland workspace layout current 5`, `fc-match sans-serif`, `xdg-settings get default-web-browser`, `opencode mcp list` and `t3 status`. Report missing integrations and declined steps.

## 5. Hardware only

The [hardware examples](reference/hardware/) are excluded from restore. The original machine ignores lid switches even on battery, ignores the power key, allows 15 s for sleep inhibitors, runs performance on battery and caps charge at 80%. Keep stock sleep behavior unless the owner understands the heat and battery risks. The ASUS preset also requests lightbar off, medium keyboard lighting and slow rainbow wave. Never copy GPU, boot, kernel or PCI choices across machines.

The ATK example covers two USB vendor IDs, including firmware mode. Prefer a device-specific match like the narrower `system/udev/` example after checking `lsusb`. Shure MV7+ uses active-session hidraw access. WirePlumber uses software ALSA mixing with a later ASUS hardware-mixer override in `wireplumber/`, Bluetooth A2DP auto-connect and a KEF USB no-suspend exception. Check `wpctl status` and test actual headphones and microphone before keeping any rule.

## Skill sources

`unslop` and `technical-writing` are snapshots from [Cursor pstack](https://github.com/cursor/plugins/tree/main/pstack/skills).

These eight skills are from [Matt Pocock's skills](https://github.com/mattpocock/skills/tree/d81f3a183412e71a5b1e84ca21bc1a35eea03a60/skills):

- `code-review`
- `grill-me`
- `diagnosing-bugs`
- `teach`
- `grilling`
- `domain-modeling`
- `codebase-design`
- `handoff`

`resolving-merge-conflicts` is from commit `153fc1b93de6584562765cdce299324e1ff9e661`, before the author removed it. `grill-me` depends on `grilling`; both are included.

Code review expects a project's issue-tracker instructions at `docs/agents/issue-tracker.md`. That project-specific setup is not part of this machine backup.

These eleven public examples are an older collection. The laptop uses a separate private rule and skill library. Leave its replacement up to the new owner. Omarchy supplies its own skills; preserve those links.
