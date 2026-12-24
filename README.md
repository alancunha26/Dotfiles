<picture><source media="(max-width: 900px)" srcset="Extras/previews/banner-phone.webp"><source media="(prefers-reduced-motion: reduce)" srcset="Extras/previews/banner-still.webp"><img src="Extras/previews/banner.webp" width="100%" alt="Dotfiles. Arch Linux and Hyprland. One script sets it all up. A cat sleeps on a desk in front of two monitors, on a tiny planet under a big moon."></picture>

<p align="center">
  <a href="#install">Install</a> ·
  <a href="#whats-inside">What's inside</a> ·
  <a href="#keys">Keys</a> ·
  <a href="#keep-it-in-sync">Keep it in sync</a> ·
  <a href="#setup-notes">Setup notes</a>
</p>

These are the dotfiles for my [Arch Linux](https://archlinux.org/) desktop, built on the [Hyprland](https://hypr.land/) Wayland compositor and themed with Tokyo Night Moon. A single script, [`dots`](dots), installs everything on a fresh machine and keeps it in sync with this repo afterwards.

<a href="Extras/previews/desktop.webp"><img src="Extras/previews/desktop.webp" width="100%" alt="Three tiled windows: fastfetch with a pixel art cat at a window, Neovim and lazygit"></a>

<table>
  <tr>
    <td width="50%"><a href="Extras/previews/launcher.webp"><img src="Extras/previews/launcher.webp" alt="A full screen grid of apps over the blurred wallpaper"></a><br><b>App launcher</b> · <kbd>Super</kbd> <kbd>Space</kbd></td>
    <td width="50%"><a href="Extras/previews/keybinds.webp"><img src="Extras/previews/keybinds.webp" alt="A searchable list of keybinds and what they do"></a><br><b>Keybind cheat sheet</b> · <kbd>Super</kbd> <kbd>/</kbd></td>
  </tr>
  <tr>
    <td><a href="Extras/previews/wallpapers.webp"><img src="Extras/previews/wallpapers.webp" alt="A grid of wallpaper thumbnails"></a><br><b>Wallpaper picker</b> · <kbd>Super</kbd> <kbd>W</kbd></td>
    <td><a href="Extras/previews/panel.webp"><img src="Extras/previews/panel.webp" alt="A side panel with a calendar, quick buttons and notifications"></a><br><b>Notification center</b> · <kbd>Super</kbd> <kbd>Shift</kbd> <kbd>Esc</kbd></td>
  </tr>
</table>

## Install

On a fresh Arch install, log in as your user (from a TTY is fine) and run:

```shell
bash <(curl -fsSL https://raw.githubusercontent.com/alancunha26/Dotfiles/main/dots) install
```

It clones this repo to `~/.dotfiles` and runs `~/.dotfiles/dots install`, which asks for your password once and sets everything up. Reboot when it finishes. Running it again is safe: every step skips what is already there.

Add `--dry-run` to see what it would do without changing anything.

> [!NOTE]
> This is my own machine's setup, with AMD drivers and my apps. On different hardware, swap out [hardware.txt](Extras/packages/hardware.txt) or install only some groups with `dots install --groups base,core`.

<details>
<summary><b>What each step does</b></summary>
<br>

The steps run in this order. Run a subset with `--only` or `--skip`.

| Step         | What it does                                                                                       |
| ------------ | -------------------------------------------------------------------------------------------------- |
| `pacman`     | Enables `[multilib]`, refreshes the keyring, upgrades the system                                   |
| `aur`        | Installs `git`, `base-devel` and builds `yay`                                                      |
| `migrations` | Runs pending [migrations](Extras/migrations) (on a fresh machine: marks them all done)             |
| `link`       | Symlinks [Configs](Configs) into `$HOME`, backing up anything in the way                           |
| `packages`   | Installs every package in [Extras/packages](Extras/packages) that isn't installed yet              |
| `system`     | Copies [Extras/system](Extras/system) into `/` (keyboard layout, zram, headset, mirror refresh)    |
| `shell`      | Oh My Zsh with zsh-autosuggestions and zsh-vi-mode, and zsh as the login shell                     |
| `runtimes`   | asdf plugins and the versions pinned in [.tool-versions](Configs/.tool-versions), npm globals      |
| `themes`     | Clones my [Themes](https://github.com/alancunha26/Themes) and links GTK, icon and cursor themes    |
| `apps`       | Claude Code, the Betterbird profile, the cat art for fastfetch and T3 Code                         |
| `services`   | Enables NetworkManager, LACT, fstrim, reflector, paccache, oomd, ly and the Hyprland user services |

</details>

<details>
<summary><b>What you still do by hand</b></summary>
<br>

- **Proton GE** installs into Steam's folder, so open Steam once and then run `dots update`.
- **Pushing**: the clone uses HTTPS, with pushes going over SSH. Add an SSH key to GitHub first.
- **Godot**, **Steam** and **drive backups**: see the [setup notes](#setup-notes).
- **A user other than `alancunha`**: two configs hold full `/home/alancunha/...` paths, so edit them by hand. [GTK bookmarks](Configs/.config/gtk-3.0/bookmarks) (Nautilus's sidebar) only take full `file://` paths. The [D&D importer config](Configs/.config/5etools-importer/config.json) could use `~/...` once 5etools-importer expands `~` when it loads its config, which it doesn't yet.

</details>

## What's inside

| Part                | What I use                                                                                                                                                             |
| ------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Compositor          | [Hyprland](Configs/.config/hypr), configured in Lua, with hyprlock, hypridle, hyprpaper and hyprsunset                                                                 |
| Bar                 | [Waybar](Configs/.config/waybar)                                                                                                                                       |
| Launcher and menus  | [Rofi](Configs/.config/rofi): apps, files, windows, clipboard, emoji, wallpapers, power                                                                                |
| Notifications       | [SwayNC](Configs/.config/swaync), and [SwayOSD](Configs/.config/swayosd) for the volume popup                                                                          |
| Terminal and shell  | [kitty](Configs/.config/kitty), zsh with [Starship](Configs/.config/starship.toml), [fastfetch](Configs/.config/fastfetch), [btop](Configs/.config/btop)               |
| Editor and git      | [Neovim](Configs/.config/nvim) nightly and [lazygit](Configs/.config/lazygit)                                                                                          |
| Apps                | Zen Browser, Nautilus, [Betterbird](Configs/.config/thunderbird/default), [cliamp](Configs/.config/cliamp) for music, mpv, [zathura](Configs/.config/zathura), Obsidian |
| Look                | Tokyo Night Moon, Papirus icons, BreezeX cursor, JetBrains Mono. GTK, icon and cursor themes live in my [Themes](https://github.com/alancunha26/Themes) repo            |
| Coding agents       | [Claude Code](Configs/.claude) and [Codex](Configs/.codex), sharing one set of [skills](Configs/.agents/skills)                                                        |

## Keys

<kbd>Super</kbd> <kbd>/</kbd> searches every keybind on the machine, read live from Hyprland, kitty and Neovim. These are the ones to start with:

| Keys                                                                              | What it does                           |
| --------------------------------------------------------------------------------- | -------------------------------------- |
| <kbd>Super</kbd> <kbd>Return</kbd>                                                | Terminal                               |
| <kbd>Super</kbd> <kbd>Space</kbd>                                                 | App launcher                           |
| <kbd>Super</kbd> <kbd>Q</kbd>                                                     | Close window                           |
| <kbd>Super</kbd> <kbd>H</kbd> <kbd>J</kbd> <kbd>K</kbd> <kbd>L</kbd>              | Move focus left, up, down, right       |
| <kbd>Super</kbd> <kbd>1</kbd> to <kbd>0</kbd>                                     | Go to a workspace (<kbd>Shift</kbd> moves the window there) |
| <kbd>Super</kbd> <kbd>R</kbd>                                                     | Resize mode, <kbd>Esc</kbd> to leave   |
| <kbd>Super</kbd> <kbd>V</kbd>                                                     | Clipboard history                      |
| <kbd>Super</kbd> <kbd>P</kbd>                                                     | Screenshot an area (<kbd>Shift</kbd> opens a menu) |
| <kbd>Super</kbd> <kbd>M</kbd>                                                     | Music player                           |
| <kbd>Super</kbd> <kbd>Delete</kbd>                                                | Power menu                             |

They are all in [keybinds.lua](Configs/.config/hypr/hyprland/keybinds.lua).

## Keep it in sync

The repo is the source of truth. Change it, then let `dots` apply the change:

```shell
dots update                   # pull the repo, upgrade everything (AUR and nightlies too), re-apply
dots status                   # what's new upstream, and how this machine differs from the repo (read-only)
dots status refresh           # the same, checking upstream now instead of using the hourly check
dots add obs-studio -g extras # install a package and record it in Extras/packages/extras.txt
dots remove obs-studio        # uninstall it and drop it from the lists
dots prune                    # uninstall packages installed by hand that no list mentions
dots link                     # re-create the symlinks (e.g. after adding a file to Configs/)
dots adopt ~/.config/foo      # move an existing config into Configs/ and link it back
```

Every command accepts `--dry-run`. `dots update` and `dots install` write a full log to `~/.local/state/dots/logs/`.

<a href="Extras/previews/status.webp"><img src="Extras/previews/status.webp" width="100%" alt="The dots status page: upstream updates with their commits, then packages, links, system files, migrations, mail and backups on this machine"></a>

An icon with a count appears next to the clock when `dots update` has something to bring in. It checks hourly and after every `dots` run. It turns amber when something needs a decision, like a package in no list or a `.pacnew` file, and red when the check couldn't finish. Click it to open the page above, with keys to update, prune, merge `.pacnew` files or re-link.

<details>
<summary><b>How prune decides what to remove</b></summary>
<br>

`dots prune` removes packages that are explicitly installed but in no list, together with the dependencies they leave unused. A package something still requires stays, as a plain dependency. It shows everything that will go (and the space freed) and pacman asks before removing anything. The installer's own packages (kernel, firmware, bootloader) are in [base.txt](Extras/packages/base.txt), so prune never touches them.

</details>

<details>
<summary><b>Dependencies with several providers</b></summary>
<br>

Some dependencies can be met by several packages (`tesseract` needs one of 128 `tesseract-data-*` language packs). Unattended, pacman silently takes option 1, which is Afrikaans in that case. Listing the provider you want avoids that: `core.txt` pins English and Portuguese. `dots` warns before installing anything that would get a default pick, and `dots status` lists the ones already on the machine.

</details>

<details>
<summary><b>Changes that a list can't express</b></summary>
<br>

Swapping a package for a conflicting one, deleting a file left behind by an old config, renaming a service: write a migration with `dots new-migration "replace foo with bar"`. Each migration runs exactly once per machine on `dots update`. See [Extras/migrations](Extras/migrations).

</details>

<details>
<summary><b>How the repo is laid out</b></summary>
<br>

| Path                    | What                                                                    |
| ----------------------- | ----------------------------------------------------------------------- |
| `dots`                  | The install/update script (also linked to `~/.local/bin/dots`)          |
| `Configs/`              | Mirrors `$HOME`; every entry is symlinked into place                    |
| `Extras/packages/*.txt` | Package lists, one group per file: base, core, hardware, extras, gaming |
| `Extras/system/`        | Files copied (not linked) into `/`                                      |
| `Extras/migrations/`    | One-off scripts, run once per machine                                   |

Inside `Configs/`, the shared directories (such as `~/.config`, `~/.local/bin`, `~/.local/share` and `~/.claude`) stay real directories and their contents are linked one by one. Everything else is linked as a whole, so files an app creates in, say, `~/.config/hypr` land in the repo. The full list is `REAL_DIRS` at the top of `dots`.

The package lists are plain text, one package per line, with `#` comments. Repo and AUR packages can be mixed; `dots` works out which is which. AUR packages are built without `-debug` split packages (see [makepkg.conf](Configs/.config/pacman/makepkg.conf)).

</details>

## Setup notes

<details>
<summary><b>Drive backups</b> · an external drive, or any folder, to Proton Drive and Google Drive</summary>
<br>

Click the cloud on the bar for the menu:

- **Back up…** picks the drive or folder and confirms with its size, where it goes and how long it should take.
- **Settings** turns each provider and its encryption on or off, picks where to pack (this PC or the drive itself) and which folders to skip.
- **Backups in the cloud** lists them and copies the restore command.

A backup runs in the background at low priority and the cloud shows how far it is. Nothing runs on its own. Upload errors are retried for about an hour, and a failed run's upload isn't lost: the next run packs again and skips the parts already uploaded, as long as the drive hasn't changed.

Each backup is one dated folder: the whole drive as `tar | zstd` in 4 GiB parts, with a checksum manifest and a `RESTORE.txt`. Each provider keeps only the latest backup: Proton deletes the old one before uploading (500 GB has no room for two), Google after. Proton encrypts everything itself, so its backups aren't encrypted again by default. Google's are, with [age](https://github.com/FiloSottile/age), and restoring them needs the private key. `drive-backup` with no arguments lists the commands.

Once per machine:

1. `age-keygen -o key.txt`, then `age-keygen -y key.txt > ~/.config/drive-backup/recipients.txt`. Save `key.txt` (the private key) in Proton Pass and on paper, then delete it: backing up only needs the public key.
2. `proton-drive auth login` (browser sign-in, the session goes to the keyring).
3. `rclone config`: a Google Drive remote named `gdrive`, ideally with your own client ID ([rclone's guide](https://rclone.org/drive/#making-your-own-client-id)); the shared one is throttled. Then turn Google Drive on in the menu.

Restore with `drive-backup restore proton|google BACKUP DIR` (add `--identity key.txt` for an encrypted one), or by hand as described in the `RESTORE.txt` inside every backup.

</details>

<details>
<summary><b>Gaming</b> · Steam launch options for gamescope</summary>
<br>

Paste this into a game's launch options on Steam:

```shell
gamescope -w 1920 -h 1080 -r 240.0 -b -e --backend=sdl --adaptive-sync --force-grab-cursor -- %command%
```

</details>

<details>
<summary><b>Godot with Neovim</b> · open scripts from the Godot editor in Neovim</summary>
<br>

The Neovim side comes with the dotfiles: [godotdev.nvim](https://github.com/Mathijs-Bakker/godotdev.nvim) (GDScript LSP, DAP debugging, docs viewer, scene tree, `:GodotRun*` commands, `gdformat` on save) plus treesitter parsers and the `server.pipe` listener. On a fresh Godot install, set the editor up by hand under `Editor > Editor Settings`:

1. **Text Editor > External**:
   - `Use External Editor`: **on**
   - `Exec Path`: `/usr/bin/nvim`
   - `Exec Flags`:

     ```
     --server {project}/server.pipe --remote-send "<C-\><C-N>:e {file}<CR>:call cursor({line}+1,{col})<CR>"
     ```

2. **Network > Language Server**:
   - `Use Thread`: **on**
   - `Show Native Symbols in Editor`: **on**. Go-to-declaration (`gD`) on a built-in class or method then opens its docs in the Godot editor (`:GodotDocsCursor` shows docs inside Neovim instead).
   - Leave the port at the default `6005` (what Neovim connects to).

These settings are global (stored in `~/.config/godot/editor_settings-*.tres`), so this is a once-per-machine setup, not per project.

To use it, open the Godot editor and launch `nvim` from anywhere inside the project (it creates `<project>/server.pipe` on startup). Double-clicking a script in Godot then opens it in the running Neovim at the right line, and the `gdscript` LSP attaches through the editor. Add `server.pipe` to the project's `.gitignore`. If scripts stop opening in Neovim after a crash, delete the stale `server.pipe` and restart Neovim.

Node-path (`$Node`) completions come from the scene file on disk, and Godot's LSP caches them until the client reconnects. The config handles this automatically: when Neovim regains focus after a scene changed on disk, it restarts the `gdscript` client. So to see new or renamed nodes in completion, save the scene (`Ctrl+S`) in Godot before switching back to Neovim. Inside tmux this needs `set -g focus-events on`.

</details>

<details>
<summary><b>Common fixes</b> · NTFS drives, audio, the login screen's keyboard layout</summary>
<br>

**An NTFS drive that won't mount** is often [marked dirty](https://wiki.archlinux.org/title/NTFS#Unable_to_mount_with_ntfs3_with_partition_marked_dirty). Clear the mark with:

```shell
sudo ntfsfix -d PATH_TO_VOLUME
```

**Audio.** My H510-PRO headset's quirks are handled automatically (a WirePlumber rule for software volume and a udev rule for its master volume). For other audio or mic problems, set things up with `alsamixer` and then run:

```shell
sudo alsactl store
```

**The `ly` keyboard layout** (`us-acentos` console keymap) is applied automatically from [Extras/system/etc/vconsole.conf](Extras/system/etc/vconsole.conf).

</details>

## What's next

- [ ] Improve `~/.local/share/applications/` organization
- [ ] Improve mpv config
- [ ] Rofi system menu
- [ ] Theme switcher
- [ ] Ly theme

## Inspirations

- [HyDE](https://github.com/HyDE-Project/HyDE/) and [ML4W](https://www.ml4w.com/)
- [Omarchy](https://github.com/basecamp/omarchy): the run-once migrations in `dots`
- [aconfmgr](https://github.com/CyberShadow/aconfmgr): the safe way `dots prune` removes packages

The banner is the desk from [the tiny planet on my website](https://alancunha.com), drawn in Three.js.
