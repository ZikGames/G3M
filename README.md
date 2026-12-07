<!-- markdownlint-disable MD013 MD033 MD041 -->

<a id="readme-top"></a>

<p align="center">
  <img src="src/assets/images/logo.png" alt="G3M logo" width="500">
</p>

<h1 align="center">G3M</h1>
<p align="center">
  Desktop mod manager for GameMaker games.
</p>

<p align="center">
  <a href="https://github.com/y114git/G3M/releases/latest"><img src="https://img.shields.io/github/v/release/y114git/G3M?style=for-the-badge" alt="Latest release"></a>
  <a href="https://github.com/y114git/G3M/releases"><img src="https://img.shields.io/github/downloads/y114git/G3M/total?style=for-the-badge" alt="Total downloads"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/y114git/G3M?style=for-the-badge" alt="License"></a>
  <img src="https://img.shields.io/badge/Python-3.14%2B-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python 3.14+">
  <img src="https://img.shields.io/badge/Desktop-Windows%20%7C%20macOS%20%7C%20Linux-4B5563?style=for-the-badge" alt="Desktop platforms">
</p>

<p align="center">
  <a href="https://github.com/y114git/G3M/releases/latest">Download</a>
  ·
  <a href="https://g3m.gitbook.io/g3m-wiki">Wiki</a>
  ·
  <a href="https://github.com/y114git/G3M/issues">Issues</a>
  ·
  <a href="CHANGELOG.md">Changelog</a>
  ·
  <a href="https://discord.gg/2MFdvFfD9a">Discord</a>
  ·
  <a href="https://t.me/y_maintg">Telegram</a>
</p>

<details>
<summary><strong>Table of Contents</strong></summary>

- [What Is G3M](#what-is-g3m)
- [Highlights](#highlights)
- [A Closer Look](#a-closer-look)
- [Features](#features)
- [Supported Games](#supported-games)
- [Catalog](#catalog)
- [Build From Source](#build-from-source)
- [Development and Tests](#development-and-tests)
- [installation](#installation)
- [Customization and Localization](#customization-and-localization)
- [Legal](#legal)

</details>

## What Is G3M

G3M *(formerly DELTAHUB)* is a desktop manager for GameMaker mods. Browse GameBanana, install and organize mods, switch profiles, create patches, and launch supported games from one app.

G3M currently supports DELTARUNE, DELTARUNE Demo, UNDERTALE, UNDERTALE Yellow, Pizza Tower, Sugary Spire, and FRICKBEARS3. You can also add custom games through the in-app Game Manager.

Release downloads are available for Windows, Linux, and macOS on both x86_64 and ARM64 computers.

## Highlights

- Browse, install, launch, edit, convert, and package mods without switching between several tools.
- Keep separate playthroughs, test setups, or modpacks in profiles with their own active mods and launch settings.
- Create patches, merge mods, compare files, and prepare installs from the same application.
- Download plugins and themes from the Catalog, manage saves, and customize G3M's appearance.
- Keep download history, mod versions, and game restore points.

## A Closer Look

<details open>
<summary><strong>Show or hide the screenshots</strong></summary>

<p align="center">
  <img src="screenshots/mods-browser.png" alt="The G3M mods browser" width="900">
  <br>
  <em>Browse GameBanana inside the app, with filters for game, tags and verified mods.</em>
</p>

<p align="center">
  <img src="screenshots/appearance.png" alt="The G3M appearance settings" width="900">
  <br>
  <em>Change background, logo, font, music, colors and border radius, pick a downloaded theme, or import and export one.</em>
</p>

<p align="center">
  <img src="screenshots/themes-catalog.png" alt="The G3M theme catalog" width="900">
  <br>
  <em>Download themes and plugins from the built-in catalog and apply them in one click.</em>
</p>

<p align="center">
  <img src="screenshots/save-manager-plugin.png" alt="The DR Save Manager plugin" width="900">
  <br>
  <em>Plugins add their own tabs: DR Save Manager lists every DELTARUNE save slot by chapter.</em>
</p>

<p align="center">
  <img src="screenshots/save-editor.png" alt="Editing a DELTARUNE save" width="700">
  <br>
  <em>Edit a save slot in simple or advanced mode, with undo and redo.</em>
</p>

</details>

## Features

### Discovery and installation

- Browse supported GameBanana games directly in the app, with metadata, screenshots, descriptions, and per-post file selection when a page has multiple compatible downloads.
- Install from GameBanana, external URLs, local archives, or one-click install links.
- Use Manual Install to configure downloaded files in one window. G3M fills in GameBanana details and detects confirmed patch destinations. Configure multiple files or folders together and read the mod's instructions during setup.
- Hide unwanted browser results with the blocklist manager. Entries can be scoped globally or per game, and can block by mod ID, name, or category.

### Library, profiles, and versions

- Manage installed mods in a local library with drag-and-drop import and export, README viewing, screenshots, and mod metadata.
- Create multiple library profiles with their own active mod selections and profile-scoped settings. Profiles can be created, renamed, duplicated, deleted, reordered, exported, and imported.
- Save per-mod version snapshots in each mod folder. Versions can be created locally, imported from archives, switched back in place, deleted, and downloaded from GameBanana for supported linked mods.
- Update several GameBanana mods at once from Update Mods, with a backup of the current version by default. Optional automatic updates can cover one game, one profile, or all profiles.
- Save game versions as restore points, with or without a profile's mods applied. Restore, export, or import them when needed.

### Mod creation, editing, and conversion

- Create mods in the Mod Editor. Combine patches, file replacements, and archive contents, arrange their order, then export the mod to share it.
- Use folder references that follow each player's game setup, and define reusable names for paths used throughout a mod.
- Set required and incompatible mods in the Compatibility tab, along with any required order. Built-in help explains the editor's options.
- Import DELTAMOD packages and supported PizzaOven mods into your library.
- Import CYOP/AFOM-style Pizza Tower mods and keep them alongside your other mods in G3M.

### Patching and modding tools

- Use the built-in Modding Tools window to create patches, apply patches, merge patch sets, inspect patch info, compare files, and export diff reports.
- Convert mods between full game files and supported patch formats, including `.g3mpatch` and `.xdelta`.
- Launch multi-mod setups and create packaged modpacks. Use the diagnostics preview to see planned changes and conflicts before launching.

### Launch and compatibility

- Launch supported games with or without mods, directly or through Steam where available.
- Create standalone shortcuts that launch the selected game, profile, chapter, and mods without opening the full G3M window first.
- Choose DELTARUNE chapters directly where supported and select mods for individual chapters.
- Use PortProton on Linux for compatible Windows games.
- Choose whether to restore game files after playing, keep mods applied, or apply them without starting the game.
- Review required mods and suggested arrangements before launch. G3M can activate installed requirements and download missing ones from GameBanana when available.

### Downloads and recovery

- Track downloads in a dedicated queue with progress and status information.
- Retry, cancel, install, overwrite, continue manual setup, or delete entries from the downloads window as needed.
- Control download behavior from settings. G3M supports disabling automatic use after download, deleting downloaded files after use, and keeping local imports in download history.

### Interface and help

- Open built-in About and Changelog dialogs without leaving the app. The About dialog links to releases, wiki, issues, the local G3M data folder, Discord, and Telegram.
- Switch between installed themes or import and export theme archives. Theme packages can include color settings, media assets, and custom fonts.
- Change UI scale, border radius, theme colors, background media, and startup sound behavior from settings.
- Hide the Library tab if you want a slimmer layout for browsing and tool-focused use.
- Use bundled language packs or add external language files. G3M currently ships with English, Russian, Spanish, Korean, Japanese, Chinese Simplified, and Chinese Traditional.

## Supported Games

| Game | Browser / GameBanana | Library / Launch | Notes |
| --- | --- | --- | --- |
| DELTARUNE | Yes | Yes | Chapter selection and mods for individual chapters; Steam launch available. |
| DELTARUNE Demo | No (Download from DELTARUNE) | Yes | Supports local use and has a built-in full-install. |
| UNDERTALE | Yes | Yes | Steam launch available. |
| UNDERTALE Yellow | Yes | Yes | Includes a built-in full-install. |
| Pizza Tower | Yes | Yes | Includes PizzaOven conversion and CYOP/AFOM handling. |
| Sugary Spire | Yes | Yes | Built-in game download and installation. |
| FRICKBEARS3 | Yes | Yes | Built-in game download and installation. |

Add custom GameMaker games in the Game Manager, choose their game files, and optionally connect Steam launch and GameBanana browsing.

## Catalog

Open *Settings > Catalog* to browse plugins and themes.

Install themes, apply them, or remove them from the Themes section. Themes can include colors, backgrounds, music, startup sounds, and fonts. Installed themes are also available in *Appearance*.

Plugins add tools and extra screens. Install them from the Plugins section or a local archive, then enable them to use their features. Available plugins include:

- `DR Save Manager` for collecting, switching, and editing DELTARUNE saves.
- `Custom Saves Folders` for choosing different save folders for games, profiles, or selected mods.

## Build From Source

G3M requires Python 3.14 or newer.

```bash
git clone https://github.com/y114git/G3M.git
cd G3M
python -m pip install -e ".[dev,test,build]"
python src/main.py
```

To build an executable:

```bash
pyinstaller builds/G3MExecutable.spec
```

### Nix (this fork)

this fork uses nix with flakes

add this into your [insert name of configuration file as you installed nix] and rebuild nix(OS)

```nix
      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];
```

now you can run ts:

```bash
nix run github:ZikGames/G3M/python-nix
```

or according to next section:

```bash
git clone https://github.com/ZikGames/G3M/python-nix
cd G3M
```

## Development and Tests

Run the full automated suite with:

```bash
pytest
```

Useful local commands:

```bash
ruff check .
basedpyright
pytest tests/unit
pytest tests/integration
pytest tests/ui
```

The repository includes unit, integration, and Qt UI coverage for core areas such as protocol handling, downloads, profiles, plugin services, GameBanana integration, patching, game versions, dialogs, and widgets.

### Nix devshell

in that folder you can run:

```bash
nix develop .#devtest
pytest
```

<details>
<summary>also you can use xvfb</summary>

```bash
LC_ALL=C xvfb-run -a pytest -k "not test_removed_usage_reporting_has_no_tracked_references and not test_startup_with_sample_archive and not test_disable_plugin_actions_hides_plugin_section and not test_title_bar_menu_restores_focus and not test_settings_view_builder_creation"
```

</details>

## installation

### NixOS

```nix
# flake.nix
inputs.g3m.url = "github:ZikGames/G3M/python-nix";

# configuration.nix
{ inputs, pkgs, ... }:
{
  imports = [ inputs.g3m.nixosModules.default ];
  programs.g3m = {
    enable = true;
    package = inputs.g3m.packages.${pkgs.stdenv.hostPlatform.system}.g3m;
  };
}
```

<details>
<summary>Ready-to-use module for the dendritic pattern</summary>

```nix
{
  flake-file.inputs = {
    g3m.url = "github:ZikGames/G3M/python-nix";
  };
  flake.nixosModules.g3m = { pkgs, inputs, ... }: {
    imports = [ inputs.g3m.nixosModules.default ];
    programs.g3m = {
      enable = true;
      package = inputs.g3m.packages.${pkgs.stdenv.hostPlatform.system}.g3m;
    };
  };
}
```

</details>

### G3MStudio

the **Open in G3MStudio** button in Modding tools opens G3MStudio, and the flake builds it:

```bash
nix run github:ZikGames/G3M/python-nix#g3mstudio
```

to install it system-wide, add the package next to G3M:

```nix
{ inputs, pkgs, ... }:
{
  environment.systemPackages = [
    inputs.g3m.packages.${pkgs.stdenv.hostPlatform.system}.g3mstudio
  ];
}
```

it installs the `G3MStudio` executable and the `g3mstudio.desktop` entry, so the button in G3M finds it.

### Games on NixOS

G3M patches `data.win` in place, and the Nix store is read-only. the flake therefore seeds a writable copy of a game and points G3M at it. DELTARUNE runs on the deltaRunner it ships with; FRICKBEARS3 and Pizza Tower get an official GameMaker Linux runner built for the runtime version set in `nix/frickbears3.nix` and `nix/pizzatower.nix`.

```nix
{ inputs, pkgs, ... }:
{
  imports = [ inputs.g3m.homeModules.default ];
  programs.g3m = {
    enable = true;

    deltarune = {
      enable = true;
      seed = inputs.g3m.packages.${pkgs.stdenv.hostPlatform.system}.deltarune-seed;
    };

    frickbears3 = {
      enable = true;
      seed = inputs.g3m.packages.${pkgs.stdenv.hostPlatform.system}.frickbears3-seed;
      source = "/home/you/games/frickbears3"; # folder with Frickbears3.exe
    };

    pizzatower = {
      enable = true;
      seed = inputs.g3m.packages.${pkgs.stdenv.hostPlatform.system}.pizzatower-seed;
      source = "/home/you/games/pizzatower"; # folder of the unofficial Linux port
    };
  };
}
```

- `source` is the Windows game folder that gets copied, `seed` is the seeding script from this flake, `gamePath` is the writable copy and defaults to `~/.local/share/<game>`.
- the seed runs on every Home Manager activation. it copies once, writes a stamp, and copies again only when `source` or the runner changes. a non-empty `gamePath` that the seed did not create is left untouched and reported.
- `deltarune.source` does not exist: its copy is made from the deltaRunner package.
- if your home directory is wiped on boot, preserve the same paths (for example `~/.local/share/DELTARUNE`, `~/.local/share/frickbears3`, `~/.local/share/pizzatower`), otherwise the copy is lost and seeded again on the next activation.
- the runner version matters: a runtime older than the one the game was built with fails with `Unable to find function ...` or `Unhandled break instruction`. raise `version` in the game's file of `nix/` and rebuild.
- the Pizza Tower runner is pinned to `2022.11.1.75`, the runtime its unofficial port bundles FMOD for; this build was tested on the rutracker port (`v1.1.28`). the official Windows build of the same game does not start on any Linux runner: `2022.11` stops at `obj_longintro` with an unresolved sprite, `2023.8` hangs after gamepad setup, `2024` segfaults. use the port folder as `source`.

## Customization and Localization

Import and export themes, add custom fonts and language packs, or adjust the built-in appearance settings. See the [G3MWiki](https://g3m.gitbook.io/g3m-wiki) for setup guides and details about creating themes, translations, plugins, and mods.

## Legal

- [License](LICENSE)
- [Security Policy](SECURITY.md)
- [Third-Party Notices](THIRD_PARTY_NOTICES.md)

## note from fork manager

Y114 - ☝✌💧❄☜☼

Zik1213 - Alphys

<p align="right"><a href="#readme-top">Back to top</a></p>
