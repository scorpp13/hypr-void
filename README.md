<div align="center">

# Hypr-Void Environment

**A modular, Lua-configured Hyprland desktop environment for Void Linux with dynamic Pywal theming.**
![Void Linux](https://img.shields.io/badge/OS-Void%20Linux-478061?style=for-the-badge&logo=voidlinux&logoColor=white)
![Hyprland](https://img.shields.io/badge/WM-Hyprland-58E1FF?style=for-the-badge&logo=wayland&logoColor=black)
![Lua](https://img.shields.io/badge/Config-Lua-2C2D72?style=for-the-badge&logo=lua&logoColor=white)
</div>
<details>
<summary><b>📸 Click here to preview screenshots</b></summary>
<br>
<p align="center">
  <img src="preview/merge_d1026_205712.jpg" width="800" alt="Preview 1"/><br>
  <img src="preview/merge_120326_194954.jpg" width="800" alt="Preview 2"/><br>
  <img src="preview/merge_d1026_170150.jpg" width="800" alt="Preview 3"/>
</p>
</details>
---
## ✨ Features
- **Lua-based Configuration:** Clean and modular Hyprland setup powered by Lua scripts.
- **Dynamic & Monochrome Themes:** Automatic `pywal` accent color generation from wallpapers, paired
with clean Waybar presets.
- **Safe & Automated Installer:** Built-in system checks, automatic backups of existing dotfiles, and
safe error handling.
- **Easy App Customization:** Seamless integration of user applications via `userapps.sh`.
> [!NOTE]
> - The Hypr-Void environment is designed for use with a clean installation of the Void Linux base
system. It can also be used on an existing system.
> - A new installation script will create a backup of your configuration files. During installation,
the script will check your system before making any changes. If anything goes wrong, the script will
exit. You can later check for errors before making changes.
> - Please note that Hyprland is not officially supported in Void Linux. Necessary binaries from a
third-party repository are used. Some of them may be disabled or conflict with system libraries.
> - In this case, you can remove them from `necessary-packages`. I don't recommend doing this.
Otherwise, the Hypr-Void environment will not function properly until you make the necessary changes
to the environment configuration files.
>
> **Replaceable user-defined apps (do not affect core environment stability):**
> browser, terminal emulator, GUI file manager, CLI file manager, media player, volume control.
---
## 🚀 Installation
### 1. Install Void Base System
Boot from the latest Void Linux Live ISO and run:
```bash
void-installer
```
### 2. Clone the Repository
After rebooting into your new system, install `git` and clone the repository:
```bash
sudo xbps-install -S git
git clone https://github.com/scorpp13/hypr-void.git ~/hypr-void
```
<details>
<summary><i>Click here to view alternative mirrors</i></summary>
<br>
- **GitLab:** https://gitlab.com/scorpp13/hypr-void
- **Codeberg:** https://codeberg.org/scorpp13/hypr-void
- **SourceCraft:** https://sourcecraft.dev/scorpp13/hypr-void
- **Gitea:** https://gitea.com/scorpp13/hypr-void
</details>
### 3. Run the Installation Script
```bash
cd ~/hypr-void/
./install.sh
```
**Optional Audio Fix:** For systems with the `sof-essx8336` sound card, copy the preconfigured
modprobe rule:
```bash
sudo cp -f alsa-base.conf /etc/modprobe.d/
```
---
## ⚠ Important Technical Notes
> [!WARNING]
> - **`gum` Version Pinning (`v1.7`):** `gum` v2 has bugs that cause some scripts to malfunction. To
ensure everything works out of the box, `install.sh` installs the tested `gum` v1.7 binary into
`/usr/local/bin/gum` (which takes priority over `/usr/bin/gum`).<br>
>   *To switch back to the system version later, run:* `sudo rm -f /usr/local/bin/gum`
> - **Polkit Agent (`kde-polkit-agent`):** `hyprpolkitagent` is not particularly stable on Void
Linux, so `kde-polkit-agent` is used by default.<br>
>   *If you prefer `hyprpolkitagent`, edit `~/.config/hypr/conf/autostart.lua`, find the line with
`polkit-kde-authentication-agent-1`, and replace it with `hyprpolkitagent`.*
---
## 🛠 Post-Installation & Default Apps
> [!IMPORTANT]
> **After launching the Hypr-Void environment for the first time:**
> 1. Run `waypaper`, choose your wallpapers folder, and select your preferred wallpaper.
> 2. Reload Hyprland (`SUPER + R`) to dismiss initial warnings (generated before `wal` colors exist
in cache).
> 3. Install your preferred applications and run `userapps.sh` to integrate them into the
configuration.
> 4. Uninstall any unnecessary default user-defined apps and remove their configs if you don't need
them.
| Category | Default App | Replaceable |
| :--- | :--- | :---: |
| **Browser** | `vivaldi` | ✅ |
| **Terminal** | `kitty` | ✅ |
| **GUI File Manager** | `thunar` | ✅ |
| **CLI File Manager** | `vifm` | ✅ |
| **Media Player** | `mpv` | ✅ |
| **Volume Control** | `pwvucontrol` | ✅ |
<div align="center">

### Enjoy! `^;^`

</div>
