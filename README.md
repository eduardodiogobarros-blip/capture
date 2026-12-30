# readme 
# 📸 Capture - Snap to Google AI Mode (Ubuntu Wayland + Chrome)
![Demo](./demo.gif)


An automation tool for **Ubuntu (GNOME Wayland)** that lets you select any screen region using a global shortcut (`Ctrl + Shift + D`), brings Google Chrome to the foreground without duplicating tabs, and automatically uploads and submits the screenshot to **Google AI Mode** (`https://google.com`).

---

## 🚀 How It Works

1. **Global Shortcut (`Ctrl + Shift + D`):** Registered natively via GNOME Custom Shortcuts to trigger the capture script without relying on background keyloggers blocked by Wayland.
2. **Screen Capture & Clipboard (`Flameshot` + `wl-clipboard`):** Captures a selected area, saves a temporary copy inside the extension directory, and copies the image to the Wayland clipboard.
3. **Wayland Window Focus (`Python` + `gdbus` + `Window Calls`):** Queries the GNOME Shell window tree via D-Bus to locate the active Google Chrome window ID and force it to the foreground (`Activate`), or launches a detached Chrome instance if none is running.
4. **Chrome Extension (Manifest V3):**
   - Prevents opening duplicate Google AI Mode tabs by detecting and reusing any existing `udm=50` tab.
   - Injects the captured image directly into the prompt field and waits for the upload preview to finish loading.
   - Automatically clicks the submit button.

---

## 🛠️ Prerequisites

* **OS:** Ubuntu 22.04 / 24.04+ (GNOME Shell on Wayland)
* **Browser:** Google Chrome
* **System Packages:** `flameshot`, `wl-clipboard`, `python3`, `gnome-shell-extension-manager`
* **GNOME Shell Extension:** **Window Calls** (`window-calls@domandoman.xyz`) — required on Wayland so scripts can bring Chrome windows to the foreground.

---

## ⚡ Step 1: Automated Installation

1. Clone or download this repository and open a terminal inside the project folder.
2. Make the installer executable and run it:
   ```bash
   chmod +x install.sh
   ./install.sh
   ```
   *This script installs the required dependencies, deploys the scripts (`~/captura_ia.sh` and `~/extensao-ia/`), installs the **Window Calls** GNOME extension, and registers the `Ctrl + Shift + D` shortcut.*
3. **Log out and log back in** to your Ubuntu session so GNOME Shell activates the **Window Calls** extension.
4. *(Optional Verification)* Open **Extension Manager** from the Ubuntu applications menu and confirm that **Window Calls** is toggled **ON**.

---

## 🧩 Step 2: Mounting the Extension in Google Chrome (Developer Mode)

After running `install.sh`, the extension files are ready inside `~/extensao-ia`. Follow these steps to mount the plugin in Google Chrome:

1. Open **Google Chrome**.
2. In the address bar, type the following address and press **Enter**:
   ```text
   chrome://extensions/
   ```
3. In the **top-right corner**, toggle **Developer mode** **ON**.
4. In the **top-left corner**, click the **Load unpacked** button.
5. In the file selection window:

    - Navigate to your **Home** directory (`~`).
    - Select the **`extensao-ia`** folder (`~/extensao-ia`).
    - Click **Select** (or **Open**).

> **⚠️ Important:** You **must** load the extension from **`~/extensao-ia`** (and **not** from the repository's `chrome-extension/` folder). During capture, `~/captura_ia.sh` saves the temporary screenshot (`ultima_captura.png`) directly inside `~/extensao-ia` so the extension can read and upload it.

6. Verify that **Google AI Auto-Paste & Send (v1.1)** appears in your extensions list with its toggle switched **ON** and zero errors.

---

## 🎯 Step 3: Usage

1. Press **`Ctrl + Shift + D`** anywhere on your screen.
2. Drag your mouse to highlight the region you want to capture with **Flameshot**.
3. Release (or confirm) the selection — Google Chrome will immediately jump to the foreground, open or focus your single **Google AI Mode** tab, paste the image, and submit your query automatically.

---

## 🔧 Customization & Troubleshooting

* **Change the Keyboard Shortcut:**
  Go to **Ubuntu Settings → Keyboard → View and Customize Shortcuts → Custom Shortcuts → Capture to Google AI** and assign any key combination you prefer.
* **Reload After Editing Code:**
  If you modify `content.js` or `background.js` inside `~/extensao-ia`, open `chrome://extensions/` and click the **Reload (circular arrow)** icon on the extension card.
* **Chrome Does Not Come to the Foreground:**
  Make sure you logged out and logged back in after installing **Window Calls**, and check that it is enabled inside **Extension Manager**.


> **⚠️ Important:** Always load the unpacked Chrome extension from **`~/extensao-ia`** (created by `install.sh`), as `~/captura_ia.sh` saves temporary screenshots directly inside that folder.
