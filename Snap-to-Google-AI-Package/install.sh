#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=== 1. Installing System Dependencies ==="
sudo apt update
sudo apt install -y wget curl gpg flameshot wl-clipboard python3 gnome-shell-extension-manager pipx

echo "=== 2. Installing Google Chrome (Official Repository) ==="
if ! command -v google-chrome >/dev/null 2>&1; then
    KEY_URL=$(printf "https://%s/%s" "https://google.com" "linux/linux_signing_key.pub")
    REPO_URL=$(printf "http://%s/%s" "https://google.com" "linux/chrome/deb/")
    wget -q -O - https://google.com | sudo gpg --dearmor --yes -o /usr/share/keyrings/google-chrome.gpg
    echo "deb [arch=amd64 signed-by=/usr/share/keyrings/google-chrome.gpg] http://google.com stable main" | sudo tee /etc/apt/sources.list.d/google-chrome.list
    sudo apt update
    sudo apt install -y google-chrome-stable

else
    echo "Google Chrome is already installed."
fi

echo "=== 3. Installing GNOME 'Window Calls' Extension (Wayland Focus Support) ==="
pipx install gnome-extensions-cli --system-site-packages 2>/dev/null || true
"$HOME/.local/bin/gext" install window-calls@domandoman.xyz 2>/dev/null || true
gnome-extensions enable window-calls@domandoman.xyz 2>/dev/null || true

echo "=== 4. Deploying Extension Files & Python/Bash Scripts ==="
mkdir -p "$HOME/extensao-ia"
cp "$SCRIPT_DIR/chrome-extension/"* "$HOME/extensao-ia/"
cp "$SCRIPT_DIR/scripts/get_chrome_window.py" "$HOME/extensao-ia/"
cp "$SCRIPT_DIR/scripts/captura_ia.sh" "$HOME/captura_ia.sh"

chmod +x "$HOME/extensao-ia/get_chrome_window.py"
chmod +x "$HOME/captura_ia.sh"

echo "=== 5. Registering Global Shortcut (Ctrl + Shift + D) in GNOME ==="
KEY_PATH="/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom-ia/"
gsettings set org.gnome.settings-daemon.plugins.media-keys custom-keybindings "['$KEY_PATH']"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:$KEY_PATH name "Capture to Google AI"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:$KEY_PATH command "$HOME/captura_ia.sh"
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:$KEY_PATH binding "<Primary><Shift>d"

echo "=================================================================="
echo "✅ Installation Complete!"
echo "1. Log out and log back in to activate the 'Window Calls' extension."
echo "2. Follow EXTENSION_SETUP.md to load '$HOME/extensao-ia' in Chrome."
echo "=================================================================="
