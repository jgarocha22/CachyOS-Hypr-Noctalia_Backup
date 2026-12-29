# CachyOS-Hypr-Noctalia_Backup

![Desktop Preview](assets/desktop.png)

Minimalist and functional **Hyprland** configuration on **CachyOS**, focused on performance, privacy, and a keyboard-driven workflow.

## Environment

| Component | Details |
| :--- | :--- |
| **OS** | CachyOS Linux |
| **Compositor** | Hyprland (`.lua` + `hyprmod`) |
| **Shell / Bar** | Noctalia |
| **Terminal / Shell** | Kitty / Fish |
| **Screen Recording / Editing** | `gpu-screen-recorder` + `losslesscut-bin` |
| **Browser** | Brave Origin (KWallet + WebHID) |

## Quick Install

```bash
git clone https://github.com/jgarocha22/CachyOS-Hypr-Noctalia_Backup.git ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
```

## Repository Structure

- `hypr/` — Core Hyprland configuration (`hyprland.lua`, `hyprland-gui.lua`).
- `hyprmod/` — Additional modules and tweaks.
- `noctalia/` — Exported Noctalia configuration (`.toml`).
- `system/` — `udev` rules and system-level adjustments.
- `assets/` — Screenshots and preview media.

## Post-Install Notes

- If you use the exported Noctalia `.toml` file, import it from the GUI after logging in.
- Double-check any absolute paths inside your configs if your username changes on a fresh install.
- For browser-based peripheral configuration (WebHID), make sure `99-webhid.rules` is copied to `/etc/udev/rules.d/` and reloaded.
- Noctalia stores its active configuration in `~/.local/state/noctalia/settings.toml` (avoid committing the entire state directory, as it contains session and history data).

