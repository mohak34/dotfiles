# Saved machine settings

The snapshot was taken on 2026-10-01.

| Files | Saved behavior |
| --- | --- |
| `hypr/`, `ghostty/`, `herdr/`, `tmux/` | Personal desktop and terminal configs |
| `environment/`, `uwsm/`, `mise/` | Cursor variables, mise runtimes, and PATH for mise and Bun global commands |
| `opencode/`, `codex/` | Personal agent rules; OpenCode automatic updates disabled |
| `agents/.agents/skills/` | Eleven installed skills with their supporting files |
| `workspace-layouts/` | Workspace 5 uses scrolling; other workspaces keep the default layout |
| `wireplumber/` | Hardware volume and mute management for ASUS ALC294 card `pci-0000_05_00.6` |
| `system/udev/rules.d/70-atk-mouse.rules` | WebHID access for ATK receiver `373b:10c9` |
| `system/nvim/supermaven.lua` | Commented-out Supermaven plugin |
| `scripts/asus-preset.sh` | Battery limit 80%, lightbar off, medium keyboard brightness, slow rainbow wave |

The audio override fixed headphone output and survived a headphone reconnect. Reboot behavior and headset microphone capture have not been tested. The old microphone firmware patch and polling guard are not included.

The Tailscale service and package remain installed. Removing its web shortcut affects only the link to the web admin console.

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

Omarchy's packaged `omarchy` and `diagnose-crash` skills are supplied by Omarchy rather than copied here. Skill files live in `~/.agents/skills/`; Codex links point to those copies.
