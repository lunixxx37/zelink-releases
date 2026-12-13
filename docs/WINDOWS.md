# Zelink on Windows (preview)

[← Back to the front page](../README.md)

> **This is an early, experimental build.** Zelink is made for Linux (Hyprland). On Windows it runs through a
> small launcher that stands in for the Linux desktop shell. It has had a first play test on Windows: the hero
> appears, reacts to the mouse and fights his way through levels. Much of the rest is untested there. Expect rough
> edges – and please [report](../../../issues) what you see.

## What you need

| | |
| --- | --- |
| **Windows 10 or 11** | |
| **Python 3.10 or newer** | From [python.org](https://www.python.org/downloads/). Tick *Add python.exe to PATH* in the installer. |
| **PySide6** (Qt for Python) | Open a terminal and run once: `python -m pip install PySide6` |
| *Optional:* **Claude Code** | Only if you want the princess to chat. See [Optional AI](AI.md). On Windows it must be the real program `claude.exe` (native installer), signed in. |

## Install and start

1. Download `zelink-<version>-windows-preview.zip` from the [latest release](../../../releases/latest).
2. Optional, but good practice – check the download against the `.sha256` file next to it. In PowerShell:

   ```powershell
   Get-FileHash .\zelink-*-windows-preview.zip -Algorithm SHA256
   ```

   The value must match the one in the `.sha256` file.
3. Unpack the zip anywhere you like, for example into your Documents folder.
4. Double-click **`Zelink.bat`**.

| File | What it does |
| --- | --- |
| `Zelink.bat` | Starts the two companions (no console window) |
| `Zelink-stop.bat` | Stops them; the save game is written first |
| `Zelink-debug.bat` | Starts them in a console window that shows all messages |

There is no installer and nothing to trust blindly: the package holds only pictures and readable text files
(Python, QML, JavaScript and three short `.bat` files) – no `.exe`. Nothing is installed system-wide, nothing
starts with Windows, and nothing goes online unless you switch the AI on.

To update, stop the game, delete the old folder and unpack the new zip. Your save game stays.

## How it behaves on Windows

- The hero stands on the task bar and can stand on the top edges of your windows. How to play is the same as on
  Linux: [How to play](HOW-TO-PLAY.md).
- **Always on top.** The two stay in front of all your windows. If Windows lets them sink behind one, the launcher
  puts them in front again within a second. You can switch this off in the settings (the gear in the bag); then
  windows may cover them.
- A maximised window counts as background: the two then walk on the task bar in front of it.
- Only the main screen is used.
- "Is music playing?" is not detected, so the princess does not dance to music.

## Where things are kept

| | |
| --- | --- |
| `%USERPROFILE%\.local\share\zelink\save.json` | Your save game |
| `%USERPROFILE%\.local\share\zelink\runner.log` | Messages of the launcher – please attach it to a report |
| `%USERPROFILE%\.cache\zelink\` | The princess's cache |

To remove Zelink, stop it and delete the unpacked folder and the two folders above.

## Not tested yet

These work in tests without a real Windows screen, but nobody has confirmed them on Windows so far:

- keeping the companions in front when Windows lets them sink behind a window,
- standing on the right window edge when windows overlap, and screens with display scaling,
- the princess (she appears after level 1), her question field and the optional AI,
- hiding while a game or a video runs in full screen.

If you try one of them, a short note in the [issues](../../../issues) – works or does not – helps a lot.
