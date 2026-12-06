<details><summary><i>Click here to preview</i></summary>
<img src="preview/merge_d1026_205712.jpg" width="800"/>
<img src="preview/merge_120326_194954.jpg" width="800"/>
<img src="preview/merge_d1026_170150.jpg" width="800"/>
</details>

# Hypr-Void environment

A working configuration of Hyprland for Void Linux.

- Config based on Lua script language.
- Dynamic desktop themes with pywal accent colors.

> **Note**
>
> - The Hypr-Void environment is designed for use with a clean installation of the Void Linux base system. It can also be used on an existing system.
> - A new installation script will create a backup of your configuration files. During installation, the script will check your system before making any changes. If anything goes wrong, the script will exit. You can later check for errors before making changes.
> - Please note that Hyprland is not officially supported in Void Linux. Necessary binaries from a third-party repository are used. Some of them may be disabled or conflict with system libraries.
> - In this case, you can remove them from `necessary-packages`. I don't recommend doing this. Otherwise, the Hypr-Void environment will not function properly until you make the necessary changes to the environment configuration files.
>
> *Replaceable apps that don't affect the Hypr-Void environment are user-defined apps:* browser, terminal emulator, GUI file manager, CLI file manager, media player, volume control.

## Installation

### Install void-base system from latest live CD

```bash
void-installer
```

### After system restart, install git package and clone hypr-void dotfiles

```bash
sudo xbps-install -S git
git clone https://github.com/scorpp13/hypr-void.git ~/hypr-void
```

<details>
<summary><i>Click here to view mirrors</i></summary>

- https://gitlab.com/scorpp13/hypr-void
- https://codeberg.org/scorpp13/hypr-void
- https://sourcecraft.dev/scorpp13/hypr-void
- https://gitea.com/scorpp13/hypr-void

</details>

### Change to dotfiles folder and start installation script

```bash
cd ~/hypr-void/
./install.sh
```

For systems with sound card `sof-essx8336`, copy the preconfig file:

```bash
sudo cp -f alsa-base.conf /etc/modprobe.d/
```

> **Warning**
>
> - `gum` v2 has bugs that cause some scripts to malfunction. To ensure everything works out of the box, `install.sh` installs the tested `gum` v1.7 binary into `/usr/local/bin/gum` (which takes priority over `/usr/bin/gum`). *If you want to switch back to the system version later, simply run* `sudo rm -f /usr/local/bin/gum`.
>
> - `hyprpolkitagent` is not particularly stable, so `kde-polkit-agent` was chosen instead. *If you want to use hyprpolkitagent, you need to make a small change to the Hyprland autostart configuration file:*
>   - edit the file `~/.config/hypr/conf/autostart.lua`
>   - find the line including `polkit-kde-authentication-agent-1`
>   - replace it with `hyprpolkitagent`

## Final steps

> **Important**
>
> *After launching the Hypr-Void environment for the first time:*
> - Run `waypaper`, choose your wallpapers folder, and select the wallpaper you prefer.
> - Reload Hyprland instance (press `SUPER+R`) to dismiss warnings (no wal colors in cache).
> - Install your preferred apps and then run `userapps.sh` to integrate them into the config.
> - Uninstall unnecessary user-defined apps and then remove their configs (if you really don't need them).
>
> **Default applications:**
> - browser = vivaldi
> - terminal = kitty
> - gui filemanager = thunar
> - cli filemanager = vifm
> - mediaplayer = mpv
> - volume control = pwvucontrol

## Enjoy

`^;^`
