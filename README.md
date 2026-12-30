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
- `hyprmod/` — `hyprmod` profiles and active profile configuration.
- `noctalia/` — Exported Noctalia configuration (`noctalia-config.toml`).
- `system/` — Package lists (`pkglist-repo.txt`, `pkglist-aur.txt`), `udev` rules (`99-webhid.rules`), Brave flags, and EasyEffects EQ presets (`EQ/`).
- `wallpaper/` — Wallpapers and profile picture (`pfp/`).
- `assets/` — Screenshots and preview media *(coming soon)*.

## Post-Install Notes

- **Noctalia config:** Noctalia stores its active configuration in `~/.local/state/noctalia/settings.toml` (avoid committing the entire state directory, as it contains session and history data). `install.sh` skips copying this automatically—copy `noctalia/noctalia-config.toml` to `~/.local/state/noctalia/settings.toml` manually if you want to restore it.
- **Paths:** Double-check any absolute paths inside `noctalia/noctalia-config.toml`.
- **Peripherals (WebHID):** If you skipped the prompt in `install.sh`, copy `system/99-webhid.rules` to `/etc/udev/rules.d/` and reload `udev` rules so web-based device configurators work in Brave.


