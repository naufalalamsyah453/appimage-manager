# appimage-manager

> Simple Bash tools to **install**, **update**, and **uninstall** AppImages on any Linux system — with interactive drag-and-drop support, clean short naming, auto `StartupWMClass`, and AppImage icon extraction.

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

Install an AppImage — copies the file, creates a clean short-named binary symlink & `.desktop` shortcut (using the first front name of the AppImage), extracts its icon (`.png`/`.svg`/`.DirIcon`), and auto-detects `StartupWMClass` from the AppImage's internal metadata.

```bash
install-appimage                               # interactive mode (drag & drop file)
install-appimage My_App-1.2.3-x86_64.AppImage  # installs as 'my'
install-appimage MyApp.AppImage --name myapp   # custom name
install-appimage MyApp.AppImage --wmclass Foo  # custom StartupWMClass
install-appimage MyApp.AppImage --icon /path/to/icon.png
install-appimage MyApp.AppImage --no-desktop --no-symlink
```

### `update-appimage`

Update an installed AppImage by **dragging & dropping** a new `.AppImage` file, via embedded update info (`appimageupdatetool`), or from a direct URL. When given a local `.AppImage`, it automatically matches the installed app, refreshes the icon and `.desktop` `StartupWMClass`, and migrates old long-named installations cleanly.

```bash
update-appimage                                # interactive mode (drag & drop or pick app)
update-appimage New_App-2.0-x86_64.AppImage    # update matching app from dropped file
update-appimage myapp New_App-2.0.AppImage     # update specific app from local file
update-appimage myapp                          # embedded update (appimageupdatetool)
update-appimage myapp --url https://...        # download replacement
update-appimage --all                          # update all installed apps
update-appimage myapp --backup                 # keep .bak of previous version
```

### `uninstall-appimage`

Remove an installed AppImage and all its associated files (symlink, `.desktop`, icons, `.bak`).

```bash
uninstall-appimage                             # interactive menu (pick by number or name)
uninstall-appimage myapp                       # remove specific app (supports prefix match)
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
| Icon (PNG)        | `~/.local/share/icons/hicolor/256x256/apps/<name>.png` |
| Icon (SVG)        | `~/.local/share/icons/hicolor/scalable/apps/<name>.svg` |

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
- `curl` or `wget` (for URL downloads)
- `appimageupdatetool` (optional — for embedded-update-info updates)

---

## 📝 License

[MIT](LICENSE)
