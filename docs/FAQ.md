# FAQ and troubleshooting

[← Back to the front page](../README.md)

### Nothing appears after `zelink start`

- Is Quickshell installed? `qs --version` should print a version.
- Are you on Hyprland? The companions need it to find your windows.
- Run one companion in the foreground to see its messages: `qs -c link`. Stop it with Ctrl+C.

### `zelink: command not found`

`~/.local/bin` is not in your `PATH`. Use `~/.local/bin/zelink start`, or add the folder to your `PATH`.

### Only the hero is there. Where is the princess?

That is intended. She joins after level 1 is cleared.

### He just stands around and does not fight

Runs are started by you: move the mouse over him and click the crossed swords.

### The next level is locked

Levels open after a wait on the real clock once the previous one is cleared. The bar shows the remaining time.
Version 0.1 ends with level 3.

### The game is in English, I want German (or the other way round)

Bag → ⚙ → Language. It applies at once and is remembered.

### Does it send anything to the internet?

No – unless you switch on the princess's AI. What is sent then is listed in [Optional AI](AI.md).

### The AI switch says something is missing

The settings page names the reason. Usually `claude` is not installed, or you have not signed in yet: run
`claude` once in a terminal.

### Where is my save game? Can I back it up?

`~/.local/share/zelink/save.json`. Copy the file while the game is stopped.

### How do I start over?

Stop the game, delete (or move away) `~/.local/share/zelink/save.json`, start again.

### Is there a Windows or macOS version?

For Windows 10 and 11 there is an early preview since version 0.2: [Zelink on Windows](WINDOWS.md). It is
experimental, and Linux stays the main version. There is no macOS version.

### Which Linux distributions does it run on?

Any distribution on which you can run Hyprland, Quickshell and Python 3. It is developed and tested on CachyOS
(Arch-based); other distributions should work but are untested. See
[Where it runs](INSTALL.md#where-it-runs).

### Does it run on Sway, KDE, GNOME, X11?

Not at the moment. Quickshell itself runs on other Wayland compositors, but Zelink reads window positions from
Hyprland.

### I found a bug / I have an idea

Please open an [issue](../../../issues). The version and build number from the settings page help a lot.

### Can I have the source code?

The source is not public. The package contains the game's QML and JavaScript files because Quickshell reads them
directly, but they are covered by the [license](../LICENSE.txt).
