#!/usr/bin/env bash
# Install Sony ULT WEAR GUI into the user profile, with the control backend
# pinned to a known upstream commit.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
UPSTREAM_REPO="https://github.com/pats01/sony-ult-wear-omarchy.git"
UPSTREAM_COMMIT="85533af176c30f4b9f7de9736d9cfff1e9743993"
APP_ID="org.jjunho.SonyUltGui"

DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
SHARE_DIR="$DATA_HOME/sony-ult-gui"
BACKEND_DIR="$SHARE_DIR/sony-ult-wear-omarchy"
BIN_DIR="$HOME/.local/bin"
APP_DIR="$DATA_HOME/applications"
ICON_DIR="$DATA_HOME/icons/hicolor/scalable/apps"

command -v python3 >/dev/null || { echo "python3 not found" >&2; exit 1; }
python3 - <<'PY' || { echo "Missing PyGObject/GTK4/libadwaita (python3-gi, gir1.2-gtk-4.0, gir1.2-adw-1)" >&2; exit 1; }
import gi
gi.require_version("Gtk", "4.0")
gi.require_version("Adw", "1")
from gi.repository import Adw, Gtk
PY
command -v bluetoothctl >/dev/null || echo "warning: bluetoothctl not found (needed to find the headphones)" >&2

echo "==> Installing backend $UPSTREAM_COMMIT"
mkdir -p "$SHARE_DIR"
if [[ -d "$BACKEND_DIR/.git" ]]; then
  git -C "$BACKEND_DIR" fetch -q origin
else
  rm -rf "$BACKEND_DIR"
  git clone -q "$UPSTREAM_REPO" "$BACKEND_DIR"
fi
git -C "$BACKEND_DIR" checkout -q "$UPSTREAM_COMMIT"

echo "==> Installing app files"
install -m 755 "$REPO_DIR/sony-ult-gui" "$SHARE_DIR/sony-ult-gui"
rm -rf "$SHARE_DIR/locale"
cp -r "$REPO_DIR/locale" "$SHARE_DIR/locale"

echo "==> Installing launcher, desktop entry and icon"
mkdir -p "$BIN_DIR" "$APP_DIR" "$ICON_DIR"
ln -sf "$SHARE_DIR/sony-ult-gui" "$BIN_DIR/sony-ult-gui"
install -m 644 "$REPO_DIR/$APP_ID.svg" "$ICON_DIR/$APP_ID.svg"
cat > "$APP_DIR/$APP_ID.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Sony ULT WEAR
Comment=Control ANC, ULT Sound and connection codec on Sony ULT WEAR
Exec=$BIN_DIR/sony-ult-gui
Icon=$APP_ID
Terminal=false
Categories=AudioVideo;Audio;
StartupNotify=true
StartupWMClass=$APP_ID
DESKTOP
update-desktop-database "$APP_DIR" >/dev/null 2>&1 || true
gtk-update-icon-cache -f -t "$DATA_HOME/icons/hicolor" >/dev/null 2>&1 || true

echo "Installed. Run 'sony-ult-gui' or open 'Sony ULT WEAR' from the app menu."
