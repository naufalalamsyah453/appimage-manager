# appimage-manager

> Simple Bash tools to **install**, **update**, and **uninstall** AppImages on any Linux system.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

---

## ⚡ Quick Install

```bash
curl -fsSL https://raw.githubusercontent.com/naufalalamsyah453/appimage-manager/main/installer.sh | bash
```

This installs `install-appimage`, `update-appimage`, and `uninstall-appimage` to `~/.local/bin`.

---

## 🛠 Tools

### `install-appimage`

Install an AppImage — copies the file, creates a symlink, extracts its icon, and generates a `.desktop` entry.

```bash
install-appimage MyApp.AppImage
install-appimage MyApp.AppImage --name myapp
install-appimage MyApp.AppImage --icon /path/to/icon.png
install-appimage MyApp.AppImage --no-desktop --no-symlink
```

### `update-appimage`

Update an installed AppImage using its embedded update info (via `appimageupdatetool`) or a direct download URL.

```bash
update-appimage myapp                          # embedded update
update-appimage myapp --url https://...        # download replacement
update-appimage --all                          # update all installed apps
update-appimage myapp --backup                 # keep .bak of previous version
```

### `uninstall-appimage`

Remove an installed AppImage and all its associated files (symlink, .desktop, icon).

```bash
uninstall-appimage myapp
uninstall-appimage myapp --yes                 # skip confirmation
uninstall-appimage --list                      # list installed apps
```

---

## 📁 File Locations

| File              | Default Path                                      |
|-------------------|---------------------------------------------------|
| AppImage          | `~/.local/share/appimages/<name>.AppImage`        |
| Symlink           | `~/.local/bin/<name>`                             |
| Desktop entry     | `~/.local/share/applications/<name>.desktop`      |
| Icon              | `~/.local/share/icons/hicolor/256x256/apps/<name>.png` |

You can override these with environment variables:

```bash
export APPIMAGE_INSTALL_DIR=~/.apps
export APPIMAGE_BIN_DIR=~/.local/bin
export APPIMAGE_DESKTOP_DIR=~/.local/share/applications
export APPIMAGE_ICON_DIR=~/.local/share/icons/hicolor/256x256/apps
```

---

## 🔄 Uninstall appimage-manager itself

```bash
bash installer.sh --uninstall
# or
curl -fsSL https://raw.githubusercontent.com/naufalalamsyah453/appimage-manager/main/installer.sh | bash -s -- --uninstall
```

---

## 📋 Requirements

- Bash ≥ 4.0
- `curl` or `wget` (for downloads)
- `appimageupdatetool` (optional — for embedded-update-info updates)

---

## 📝 License

[MIT](LICENSE)
