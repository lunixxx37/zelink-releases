<p align="center">
  <img src="assets/banner.png" alt="Zelink – two tiny companions, one idle adventure on your desktop" width="100%">
</p>

<h3 align="center">A pixel-art desktop companion game for Hyprland</h3>

<p align="center"><sub>🐧 Linux only for now · Wayland · Hyprland</sub></p>

<p align="center">
  <a href="../../releases/latest"><b>Download</b></a> ·
  <a href="docs/INSTALL.md">Install</a> ·
  <a href="docs/HOW-TO-PLAY.md">How to play</a> ·
  <a href="docs/AI.md">Optional AI</a> ·
  <a href="docs/FAQ.md">FAQ</a> ·
  <a href="CHANGELOG.md">Changelog</a>
</p>

---

A young hero and a princess move in on the bottom edge of your screen. He fights his way through levels while you
work, she keeps him company, cheers him on and picks him up when he falls. Now and then something turns up that
needs *you*: a hidden chest, a spider in a tree, a campfire to sit by.

Zelink is not a window you play in. It lives on top of your desktop, walks along your windows and stays out of
the way.

<p align="center">
  <img src="assets/fight.gif" alt="The hero fights a wave of monsters while the princess watches from a distance" width="800">
</p>

## What's inside

| | |
| --- | --- |
| ⚔️ **Idle adventure** | Three levels with 30 stages each, in Story, Medium and Hard. Start a run and let him fight. |
| 🎒 **A bag full of things** | Inventory, shop, outfits, skills, forge, level overview, unlocks and settings. |
| 🔨 **Forge** | Brew elixirs from monster materials and take sword and shield up to +5. |
| 🗺️ **Events** | Little worlds appear on your desktop. Somewhere in them is a chest – or something with eight legs. |
| 🕷️ **Golden Skulltulas** | Thirty of them hide in the events. Some sit too high to reach … for now. |
| 🔥 **Scenes for two** | Campfire, a warm scarf, naps and hugs – unlocked by luck, played by themselves. |
| 👗 **Outfits** | For both of them, bought with rupees or earned. |
| 🌍 **English and German** | Switch any time in the settings. |
| 💬 **Optional AI** | The princess can chat and look things up. Off by default, your choice. [Details](docs/AI.md) |

## A closer look

<table>
  <tr>
    <td width="50%" align="center"><img src="assets/campfire.gif" alt="The two sit down at a campfire in a storm" width="100%"><br><sub><b>Campfire</b> – when the wind picks up, they huddle.</sub></td>
    <td width="50%" align="center"><img src="assets/chest.gif" alt="A big chest drops next to the hero and opens" width="100%"><br><sub><b>The big chest</b> – the highlight of a level.</sub></td>
  </tr>
</table>

<p align="center">
  <img src="assets/event.gif" alt="A small forest appears; the hero searches it and finds a heart piece" width="860"><br>
  <sub><b>Events</b> – a small world appears. You point, he searches.</sub>
</p>

<p align="center">
  <img src="assets/boomerang.gif" alt="A Golden Skulltula sits high in a tree; the hero throws his boomerang and pulls its token down" width="860"><br>
  <sub><b>Out of reach?</b> Not with the right tool.</sub>
</p>

### The bag

<table>
  <tr>
    <td align="center"><img src="assets/bag-inventory.png" alt="Inventory tab" width="100%"><br><sub>Inventory</sub></td>
    <td align="center"><img src="assets/bag-shop.png" alt="Shop tab" width="100%"><br><sub>Shop</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/bag-forge.png" alt="Forge tab" width="100%"><br><sub>Forge</sub></td>
    <td align="center"><img src="assets/bag-levels.png" alt="Levels tab" width="100%"><br><sub>Levels and modes</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/bag-skills.png" alt="Skills tab" width="100%"><br><sub>Skills</sub></td>
    <td align="center"><img src="assets/bag-unlocks.png" alt="Unlocks tab" width="100%"><br><sub>Unlocks</sub></td>
  </tr>
</table>

## Quick start

> **Zelink is currently available for Linux only** – more precisely, for the Hyprland desktop. There is no
> Windows or macOS version. [Which systems exactly?](docs/INSTALL.md#where-it-runs)

You need **Hyprland**, **[Quickshell](https://quickshell.org)** and **Python 3**. Then one line does it all –
download, checksum, install, start:

```sh
curl -fsSL https://raw.githubusercontent.com/lunixxx37/zelink-releases/main/get.sh | sh
```

Rather look before you run? [Read the script](get.sh) first, or install by hand from the
[package](../../releases/latest):

```sh
tar -xzf zelink-*.tar.gz
cd zelink-*/
./install.sh
zelink start
```

The full guide, including autostart and removal, is in **[docs/INSTALL.md](docs/INSTALL.md)**.
New to the game? **[docs/HOW-TO-PLAY.md](docs/HOW-TO-PLAY.md)** walks you through the first hour.

## Good to know

- **Your save game** lives in `~/.local/share/link-begleiter/` and is never touched by installing or updating.
- **Nothing goes online** unless you switch the AI on. [What it sends, exactly](docs/AI.md).
- **It is early.** Version 0.1 covers the young hero's story up to level 3. More is planned.

## About

Zelink is a hobby project made with love for a certain series of adventure games. The sprites and animations were
generated with [PixelLab](https://www.pixellab.ai) and assembled by hand-written scripts; the game itself is
written in QML and JavaScript for Quickshell.

> **Unofficial fan project.** Zelink is not affiliated with, endorsed by or sponsored by Nintendo. All characters
> and names from the series belong to their respective owners. This project is free and makes no money.

This repository holds the releases, the guides and the issue tracker. The source is not public.
See [LICENSE.txt](LICENSE.txt) for the terms.
