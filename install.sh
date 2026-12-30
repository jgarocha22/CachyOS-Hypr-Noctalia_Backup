#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.config/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

echo "==> Installing Hyprland + Noctalia rice from: $REPO_DIR"

# Install official repository packages (this is optional, normally this comes by default with CachyOS)
if [ -f "$REPO_DIR/system/pkglist-repo.txt" ]; then
  read -rp "Install official repo packages from system/pkglist-repo.txt? [y/N]: " INSTALL_REPO
  if [[ "${INSTALL_REPO,,}" == "y" ]]; then
    echo "==> Installing official packages (pacman)..."
    sudo pacman -S --needed - < "$REPO_DIR/system/pkglist-repo.txt"
  fi
fi

# Install AUR packages (this is optional)
if [ -f "$REPO_DIR/system/pkglist-aur.txt" ]; then
  read -rp "Install AUR packages from system/pkglist-aur.txt? [y/N]: " INSTALL_AUR
  if [[ "${INSTALL_AUR,,}" == "y" ]]; then
    if command -v paru >/dev/null 2>&1; then
      echo "==> Installing AUR packages (paru)..."
      paru -S --needed - < "$REPO_DIR/system/pkglist-aur.txt"
    else
      echo "==> Warning: 'paru' is not installed. Skipping AUR packages."
    fi
  fi
fi

# Backup and copy dotfiles (Noctalia settings.toml is managed manually so it doesn't break xd)
mkdir -p "$BACKUP_DIR"

for dir in hypr hyprmod; do
  if [ -d "$REPO_DIR/$dir" ]; then
    if [ -d "$HOME/.config/$dir" ]; then
      cp -a "$HOME/.config/$dir" "$BACKUP_DIR/"
    fi
    mkdir -p "$HOME/.config/$dir"
    cp -a "$REPO_DIR/$dir/." "$HOME/.config/$dir/"
    echo "==> Restored: ~/.config/$dir"
  fi
done

# WebHID udev rules (optional, I use this for my keyboard and mouse web drive)
if [ -f "$REPO_DIR/system/99-webhid.rules" ]; then
  read -rp "Install udev rules (WebHID) to /etc/udev/rules.d/? [y/N]: " INSTALL_UDEV
  if [[ "${INSTALL_UDEV,,}" == "y" ]]; then
    sudo cp "$REPO_DIR/system/99-webhid.rules" /etc/udev/rules.d/99-webhid.rules
    sudo udevadm control --reload-rules && sudo udevadm trigger
    echo "==> udev rules applied."
  fi
fi

echo ""
echo "Done! Previous configs backed up to: $BACKUP_DIR"
echo "Log out and back into Hyprland, then copy noctalia/noctalia-config.toml to ~/.local/state/noctalia/settings.toml if needed."
