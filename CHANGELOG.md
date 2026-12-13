# Changelog

All notable changes to Zelink, newest first. The number in brackets is the build shown in the settings.

## 0.2.0 – Windows preview

**Build 176**

- **Windows preview.** Zelink can now be tried on Windows 10 and 11. Quickshell does not exist there, so the
  package brings its own small launcher (it needs Python and PySide6). It is an early, experimental build:
  [what you need and what to expect](docs/WINDOWS.md).
- **Always on top** (Windows): the two companions stay in front of your windows, and the launcher puts them back
  in front if Windows lets them sink behind one. A switch in the settings turns this off.
- Defeated monsters drop a find half as often: 1 % per monster instead of 2 %.

## 0.1.0 – first preview

**Build 171** – the hero puts the warm scarf on the princess only while she is really asleep. He no longer asks her
to fall asleep for it, and he no longer wakes her to show it again.

**Build 170** – fixed: when the game started before the screen was there (at login the screen can appear a few
seconds later), or when the screen went away and came back, both companions kept running but were nowhere to be
seen. They now move onto the screen by themselves.

**Build 166** – fixed: the princess could stay invisible when something interrupted her while the hero held her
in his arms. She now always comes back into view.

**Build 164** – fixed: after a start the princess could stay invisible although she was there, when the hero
spoke to her in the first half second.

**Build 163** – fixed: at the campfire the princess stood up after a few seconds and sat down the ordinary way.
She now stays by the fire until it goes out.

**Build 160** – everything the game stores now lives under one name: the save game in `~/.local/share/zelink/`,
the cache in `~/.cache/zelink/`. An existing save game (`~/.local/share/link-begleiter/`) is moved there by itself
on the first start. The license is final.

**Build 158** – balance: materials drop less often (2 % / 4 % / 8 % per monster in Story / Medium / Hard, the rare
one 0.5 %), an elixir needs 20 monster materials instead of 4, rupee rewards are lower (×0.7 / ×1 / ×1.5), a missed
event returns after 60–90 minutes, and an event leaves 30 seconds to search.

**Build 157** – a much smaller download: 35 MB instead of 450 MB. The package now holds only what this version
plays – the young hero and the young princess. Their grown-up selves are being reworked and will return with
the time travel.

**Build 155** (with 152 and 154) – fixes after the first test on a fresh machine:
- After `zelink stop`, `zelink start` could bring back only the princess, because a helper of the stopped hero
  kept the start lock.
- At start the princess no longer shows up grown-up for a moment and then changes: she appears right away the
  way the save game says, and stays hidden in a new game until the hero has met her.
- While hidden, she no longer flashes up for a split second at start.

Update by running the one-line installer again.

The young hero's story up to level 3.

### The game
- Three levels with 30 stages each, in Story, Medium and Hard
- Real-time wait between levels
- Shop, quick slots, automatic potions in cleared levels
- Skills: strength, dodge, critical hits, toughness, luck
- Forge: materials, elixirs, sword and shield up to +5
- Special finds from the big chest: shield, bomb bag, boomerang

### Events
- Eighteen small worlds with a hidden chest: heart pieces and forge materials
- Thirty Golden Skulltulas with three rewards, some of them only reachable with the boomerang
- A timer shows how long you have

### The two of them
- The princess joins after level 1, keeps her distance in fights, cheers, worries and revives
- Scenes for two, unlocked by luck: campfire (calm and in a storm), warm scarf, nap, hugs
- Outfits for both

### Around it
- English and German, switchable in the settings
- Optional AI for the princess, off by default, with a self-check in the settings
- One-command installer (`get.sh`), package installer, launcher (`zelink start|stop|restart|version`) and uninstaller
