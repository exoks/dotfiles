# Dotfiles

Personal configuration files for an Arch Linux desktop, managed with [GNU Stow](https://www.gnu.org/software/stow/). Each top-level configuration directory is a Stow package: its contents mirror paths under your home directory.

## Included configurations

| Package | Contents |
| --- | --- |
| `hypr/` | Hyprland settings, Lua alternatives, startup and switcher scripts, and desktop backgrounds/videos. |
| `kitty/` | Kitty terminal configuration, Tokyo Night theme, and `kitty_setup.sh`. |
| `neofetch/` | Neofetch system information configuration. |
| `nvim/` | Neovim Lua configuration, core options and keymaps, plugin specifications, and editor plugins. |
| `rofi/` | Rofi configuration, launcher and power menu styles, applets, scripts, color themes, and image assets. |
| `sddm/` | SDDM configuration, setup and switcher scripts, and login-screen video backgrounds. |
| `tmux/` | Tmux configuration and `tmux_setup.sh`. |
| `waybar/` | Waybar launcher, toggle and theme switcher scripts, module configuration, theme styles, and assets. |
| `wofi/` | Wofi stylesheet. |
| `zsh/` | Zsh configuration, Powerlevel10k settings, and `setup_zsh.sh`. |
| `scripts/` | Standalone macOS window switcher script. |

The repository also includes `.lesson/` notes about GNU Stow, Bluetooth, window managers, and Wi-Fi managers, plus `.gitignore` and `.luarc.json` support files.

## Install

These dotfiles target Arch Linux. Install GNU Stow (`sudo pacman -S stow`) and the applications you plan to configure. Existing files at destination paths can prevent Stow from creating links; back them up or move them before stowing.

Clone the repository and change into it:

```bash
git clone https://github.com/exoks/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

Stow the packages you want from the repository root. For example:

```bash
stow nvim kitty hypr tmux zsh waybar rofi neofetch wofi
```

Stow creates symlinks in your home directory based on each package's directory structure. Select packages individually as well, for example `stow kitty`. To preview links without changing anything, use `stow --simulate <package>`. Remove links for a package with `stow -D <package>`.

### Setup scripts

Some packages include Arch Linux scripts that install dependencies and then stow their configuration. Run the commands below from the repository root:

| Command | What it does |
| --- | --- |
| `bash kitty/kitty_setup.sh` | Installs Kitty with pacman if needed, then stows the Kitty package into your home directory. |
| `cd tmux && bash tmux_setup.sh` | Installs Tmux if needed, installs TPM, stows the Tmux config, and installs its plugins. The script stows its current directory, so run it from `tmux/`. |
| `bash zsh/setup_zsh.sh` | Installs Zsh, Oh My Zsh, and Powerlevel10k, then stows the Zsh config. It removes an existing `~/.zshrc` and uses Stow `--adopt`; back up your current shell config first. |
| `bash sddm/sddm_setup.sh` | Installs SDDM and the Silent theme, stows `sddm.conf` into `/etc`, copies theme backgrounds, and selects the included default video. Requires `yay` or `paru` and `ffmpeg`; review the script before running because it makes system-wide changes. |

The scripts may prompt for `sudo` when installing packages or writing system files. The other packages can be linked directly with Stow. `scripts/macos_switcher.sh` is a macOS-specific wallpaper script, not an Arch Linux installer.

## Notes

- Some configurations expect their related applications and scripts to be installed separately.
- This repository is primarily for personal use; feel free to explore, fork, or suggest improvements.
