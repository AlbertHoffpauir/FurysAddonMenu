# Fury's Addons Menu

**AI disclosure:** This addon's code was written with the assistance of an AI coding assistant (Claude by Anthropic), working from my designs and instructions. I test every release in game on my own characters before it goes up, and I maintain it. Please report any problem in the comments on ESOUI or in the issues here.

A small library for **Fury's addons** in The Elder Scrolls Online. It holds the one key of the Fury sidebar and the sidebar's saved settings, so the key shows once in Controls > Keybindings and your sidebar keeps its place, however many Fury addons you have installed.

On its own it does nothing you can see. Fury's addons work without it, but with it the sidebar gets its key and remembers its settings.

## Downloads

Get it from ESOUI or Minion: search for "Fury's Addons Menu". The same files are in [`FurysAddonMenu/`](FurysAddonMenu/) here, and as [FurysAddonMenu-1.2.0.zip](https://github.com/AlbertHoffpauir/FurysAddonMenu/raw/main/downloads/FurysAddonMenu-1.2.0.zip). To install by hand, copy the `FurysAddonMenu` folder to `Documents/Elder Scrolls Online/live/AddOns/`.

## What it holds

- **The key** "Show or hide the Fury sidebar", under Fury's Addons in Controls > Keybindings. It does the same as typing `/fury`.
- **The sidebar's settings**: shown or hidden, where it sits, row or column, icon size, locked, hidden in combat, shown without the cursor. One set for the whole PC, saved in `SavedVariables/FurysAddonMenu.lua`.
- **The list** the installed Fury addons put themselves on, so the sidebar and each window's title bar show one icon per Fury addon you have.

The sidebar itself, the `/fury` command and the `/fury menu` window come with the Fury addons. Everything starts turned off.

## Used by

- [Fury's Guild Toolset](https://www.esoui.com/downloads/info5063.html)
- [Fury's Character Tracker](https://www.esoui.com/downloads/info5078.html)
- [Fury's Inventory Ledger](https://www.esoui.com/downloads/info5099.html)
- [Fury's Account Sync](https://www.esoui.com/downloads/info5106.html)
- [Fury's Quality of Life](https://www.esoui.com/downloads/info5115.html)

## For addon authors

Other addons are welcome to use it, but it is made for Fury's addons and may change with them. Add `FurysAddonMenu>=120` to your `## DependsOn:` or `## OptionalDependsOn:` line. The global `FurysAddonMenu` has:

- `entries`: a table keyed by display name, each `{ name, open, settings, glyph }` (two functions and a texture path).
- `sv`: the sidebar's saved settings, ready after this library's `EVENT_ADD_ON_LOADED`.
- `Toggle()`: shows or hides the sidebar (the key calls it).

## Repository layout

| Folder | What |
|---|---|
| `FurysAddonMenu/` | The library, exactly as it goes into `Documents\Elder Scrolls Online\live\AddOns`. See its [CHANGELOG](FurysAddonMenu/CHANGELOG.md). |
| `downloads/` | Ready-made zips for each release. |
| `docs/` | The text of the library's ESOUI page. |

## License

Free to use and share for noncommercial purposes under the PolyForm Noncommercial License 1.0.0 (see [LICENSE](LICENSE)). Selling it, or any other commercial use, needs a separate license from the author.

Bug reports and ideas are welcome in the comments on ESOUI or in the issues here.
