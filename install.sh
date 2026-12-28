#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.config/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

echo "==> Instalando rice Hyprland + Noctalia desde: $REPO_DIR"

# 1. Instalar paquetes (opcional)
read -rp "¿Deseas instalar los paquetes de pkglist-repo.txt y pkglist-aur.txt? [s/N]: " INSTALL_PKGS
if [[ "${INSTALL_PKGS,,}" == "s" ]]; then
  if [ -f "$REPO_DIR/pkglist-repo.txt" ]; then
    echo "==> Instalando paquetes oficiales (pacman)..."
    sudo pacman -S --needed - < "$REPO_DIR/pkglist-repo.txt"
  fi
  if [ -f "$REPO_DIR/pkglist-aur.txt" ] && command -v paru >/dev/null 2>&1; then
    echo "==> Instalando paquetes de AUR (paru)..."
    paru -S --needed - < "$REPO_DIR/pkglist-aur.txt"
  fi
fi

# 2. Respaldo y copia de configuraciones
mkdir -p "$BACKUP_DIR"

for dir in hypr hyprmod noctalia; do
  if [ -d "$REPO_DIR/$dir" ]; then
    if [ -d "$HOME/.config/$dir" ]; then
      cp -a "$HOME/.config/$dir" "$BACKUP_DIR/"
    fi
    mkdir -p "$HOME/.config/$dir"
    cp -a "$REPO_DIR/$dir/." "$HOME/.config/$dir/"
    echo "==> Restaurado: ~/.config/$dir"
  fi
done

# 3. Reglas udev para periféricos WebHID (opcional)
if [ -f "$REPO_DIR/system/99-webhid.rules" ]; then
  read -rp "¿Deseas instalar las reglas udev (WebHID) en /etc/udev/rules.d/? [s/N]: " INSTALL_UDEV
  if [[ "${INSTALL_UDEV,,}" == "s" ]]; then
    sudo cp "$REPO_DIR/system/99-webhid.rules" /etc/udev/rules.d/99-webhid.rules
    sudo udevadm control --reload-rules && sudo udevadm trigger
    echo "==> Reglas udev aplicadas."
  fi
fi

echo ""
echo "Listo. Respaldo previo guardado en: $BACKUP_DIR"
echo "Cierra sesión y vuelve a entrar en Hyprland (y si Noctalia usa .toml, impórtalo desde su interfaz)."

