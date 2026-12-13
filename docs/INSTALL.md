# Installing Zelink

[← Back to the front page](../README.md)

## Where it runs

**Zelink is made for Linux.** For Windows there is an early preview with its own guide:
[Zelink on Windows](WINDOWS.md). There is no macOS version. The rest of this page is about Linux.

It is not tied to a particular distribution. The game itself is made of QML, JavaScript, Python and pictures,
so it runs wherever its three requirements run: **Hyprland**, **Quickshell** and **Python 3**. In practice:

| System | Status |
| --- | --- |
| Arch Linux and relatives (CachyOS, EndeavourOS, Manjaro …) with Hyprland | **Tested** – Zelink is developed on CachyOS |
| Other distributions with Hyprland (Fedora, NixOS, openSUSE, Debian/Ubuntu, Gentoo …) | Should work if you can install Quickshell there; not tested yet |
| Linux with another desktop (GNOME, KDE Plasma, Sway, any X11 desktop) | Not supported – Zelink asks Hyprland where your windows are |
| Windows 10 and 11 | **Preview** – runs through its own launcher, see [Zelink on Windows](WINDOWS.md) |
| macOS | Not available |

If you run it on a distribution not marked as tested, a short note in the [issues](../../../issues) – works or
does not – is very welcome.

## What you need

| | |
| --- | --- |
| **Hyprland** | The companions ask Hyprland where your windows are, so they can walk along them. Other Wayland compositors are not supported yet. |
| **Quickshell** | The `qs` command. Zelink is developed against Quickshell 0.3 (`quickshell-git` on Arch). |
| **Python 3** | Only the standard library is used. |
| **util-linux** | For `setsid` and `flock`; it is part of every common distribution. |
| **The Cantarell font** | Used for all texts. Without it your default font is used and things may not fit as neatly. |
| *Optional:* **Claude Code** | Only if you want the princess to chat. See [Optional AI](AI.md). |

About 45 MB of disk space are needed; almost all of it is animation frames.

## Install with one command

```sh
curl -fsSL https://raw.githubusercontent.com/lunixxx37/zelink-releases/main/get.sh | sh
```

The script [`get.sh`](../get.sh) finds the latest release, downloads the package, checks it against its
SHA-256 file, installs it for your user and starts the game. It asks for no password and needs no root rights.
If the checksum does not match, nothing is installed. Run the same line again later to update.

Piping a script from the internet into a shell means trusting it. If you prefer to read it first:

```sh
curl -fsSLO https://raw.githubusercontent.com/lunixxx37/zelink-releases/main/get.sh
less get.sh
sh get.sh
```

| Option | Effect |
| --- | --- |
| `ZELINK_START=0 sh get.sh` | Install, but do not start the game |
| `ZELINK_PACKAGE=/path/to/zelink-….tar.gz sh get.sh` | Install from a package you already downloaded |
| `ZELINK_TMP=/some/folder sh get.sh` | Use that folder as workspace instead of `~/.cache` |

While installing, the script needs about 150 MB of free space in `~/.cache` for the download and the unpacked
package. The workspace is removed when it is done.

## Install by hand

1. Download `zelink-<version>.tar.gz` from the [latest release](../../../releases/latest).
2. Optional, but good practice – check the download against the `.sha256` file next to it:

   ```sh
   sha256sum -c zelink-*.tar.gz.sha256
   ```

3. Unpack and install:

   ```sh
   tar -xzf zelink-*.tar.gz
   cd zelink-*/
   ./install.sh
   ```

`install.sh` copies the two companions to `~/.config/quickshell/link` and `~/.config/quickshell/zelda` and the
launcher to `~/.local/bin/zelink`. It needs no root rights and installs for your user only. If one of those
folders already exists, it is moved aside to `<name>.bak-<date>` first – nothing is deleted.

## Start and stop

```sh
zelink start
```

```sh
zelink stop
```

`zelink restart` and `zelink version` exist too. If your shell does not find `zelink`, `~/.local/bin` is not in
your `PATH`; run `~/.local/bin/zelink start` instead.

### Start with Hyprland

Add this line to `~/.config/hypr/hyprland.conf`:

```ini
exec-once = ~/.local/bin/zelink start
```

## Update

Run the one-line installer again – it stops a running game, installs the new version and starts it. By hand:
download the new package, `zelink stop`, run its `install.sh`, `zelink start`. Your save game is kept either way.

## Remove

From the unpacked package folder (download and unpack the package if you used the one-line installer):

```sh
./uninstall.sh
```

This removes the game and keeps your save. `./uninstall.sh --purge` deletes the save game, the princess's
settings and her cache as well.

## Where things live

| Path | What |
| --- | --- |
| `~/.config/quickshell/link`, `~/.config/quickshell/zelda` | The game |
| `~/.local/bin/zelink` | The launcher |
| `~/.local/share/zelink/save.json` | Your save game |
| `~/.local/share/zelink/zelda.json` | The princess's own settings (language, AI on/off) |
| `~/.cache/zelink/` | Walkthrough pages she has looked up (only with AI on) |

## Something is wrong?

Have a look at the [FAQ](FAQ.md), or open an [issue](../../../issues).
