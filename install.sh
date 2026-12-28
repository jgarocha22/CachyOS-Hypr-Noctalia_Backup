#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.config/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

echo "==> Installing Hyprland + Noctalia rice from: $REPO_DIR"

# 1. Install official repository packages (optional)
if [ -f "$REPO_DIR/pkglist-repo.txt" ]; then
  read -rp "Install official repo packages from pkglist-repo.txt? [y/N]: " INSTALL_REPO
  if [[ "${INSTALL_REPO,,}" == "y" ]]; then
    echo "==> Installing official packages (pacman)..."
    sudo pacman -S --needed - < "$REPO_DIR/pkglist-repo.txt"
  fi
fi

# 2. Install AUR packages (optional)
if [ -f "$REPO_DIR/pkglist-aur.txt" ]; then
  read -rp "Install AUR packages from pkglist-aur.txt? [y/N]: " INSTALL_AUR
  if [[ "${INSTALL_AUR,,}" == "y" ]]; then
    if command -v paru >/dev/null 2>&1; then
      echo "==> Installing AUR packages (paru)..."
      paru -S --needed - < "$REPO_DIR/pkglist-aur.txt"
    else
      echo "==> Warning: 'paru' is not installed. Skipping AUR packages."
    fi
  fi
fi

# 3. Backup and copy dotfiles
mkdir -p "$BACKUP_DIR"

for dir in hypr hyprmod noctalia; do
  if [ -d "$REPO_DIR/$dir" ]; then
    if [ -d "$HOME/.config/$dir" ]; then
      cp -a "$HOME/.config/$dir" "$BACKUP_DIR/"
    fi
    mkdir -p "$HOME/.config/$dir"
    cp -a "$REPO_DIR/$dir/." "$HOME/.config/$dir/"
    echo "==> Restored: ~/.config/$dir"
  fi
done

# 4. WebHID udev rules (optional)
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
echo "Log out and back into Hyprland (and if Noctalia uses a .toml file, import it from its GUI)."
