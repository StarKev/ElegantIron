<div align="center">

<h1 align="center">
<br>
<a href="https://github.com/StarKev"><img src="./assets/logo.png" alt="ElegantIron Icon" width="140"></a>
<br>
<b>ElegantIron</b>
<br>
</h1>

**English** · [Français](./README.fr.md)

[![Version](https://img.shields.io/badge/version-1.0.2-C81924.svg)](https://github.com/StarKev/ElegantIron/releases)
[![Jellyfin](https://img.shields.io/badge/Jellyfin-10.11%20%7C%2012-00A4DC.svg)](https://jellyfin.org/)
[![ElegantFin](https://img.shields.io/badge/ElegantFin-v26.09.05%2B-F2B62C.svg)](https://github.com/lscambo13/ElegantFin)
[![jsDelivr](https://img.shields.io/jsdelivr/gh/hm/StarKev/ElegantIron?label=jsDelivr%20hits&color=C81924)](https://www.jsdelivr.com/package/gh/StarKev/ElegantIron)
[![License](https://img.shields.io/badge/license-GPL--2.0-lightgrey.svg)](./LICENSE)

[**Install**](#installation--usage) · [**Features**](#features) · [**Colors**](#colors) · [**Documentation**](#documentation) · [**Changelog**](./CHANGELOG.md)

</div>

---

## Description

**ElegantIron** is a red and gold color theme for **Jellyfin**, inspired by Iron Man's armor and heads-up display, built as a layer on top of **[ElegantFin](https://github.com/lscambo13/ElegantFin)**.

It does not fork or replace ElegantFin: it only overrides its color variables. Layouts, animations and fixes still come from ElegantFin, so its updates keep arriving automatically. ElegantIron is a fan-made theme and contains no official logo or artwork.

## How it works

1. **ElegantFin** gives Jellyfin its modern layout.
2. The **[jf12 companion](https://github.com/mihaif7/elegantfin-jf12)** adapts it to the Modern layout of Jellyfin 12.
3. **ElegantIron**, loaded last, recolors everything in red and gold and adds two watermarks. The optional **HUD add-on** goes one step further with tech fonts and cut-corner buttons and cards.

## Features

| # | Feature | Description |
|---|---------|-------------|
| 1 | Carbon background | Warm near-black gradient with a gold glow (top right) and a red glow (bottom left) |
| 2 | Watermarks | A flight HUD with a faint cyan glow (top right: heading, altitude and pitch scales) and the design blueprint of the bow-tie emblem (bottom left), drawn in SVG and scaled down on mobile |
| 3 | Red accent | Play buttons, active tabs and checkboxes in deep red with gold borders |
| 4 | Gold progress | Resume bars and player seek bar in gold |
| 5 | Card hover | Gold outline and soft glow on posters (desktop) |
| 6 | Matching surfaces | Header, drawer, menus, login box, borders and tables tinted dark red |
| 7 | HUD add-on | Orbitron titles, Outfit text, cut-corner buttons and cards, bright gold frame on hover |
| 8 | Easy tuning | A few `--ei-*` variables recolor the whole theme |
| 9 | Lightweight | ~170 lines, no images to download, no JavaScript |

## Colors

| Preview | Color | Hex | Variable | Used for |
|:---:|---|---|---|---|
| <img src="./assets/colors/red.svg" alt="Red" width="96"> | Red | `#c81924` | `--ei-red` | Main accent: Play buttons, active tabs |
| <img src="./assets/colors/red-hover.svg" alt="Red hover" width="96"> | Red hover | `#ed2633` | `--ei-red-hover` | Accent on hover |
| <img src="./assets/colors/red-dark.svg" alt="Dark red" width="96"> | Dark red | `#71141a` | `--ei-red-dark` | Submit buttons |
| <img src="./assets/colors/gold.svg" alt="Gold" width="96"> | Gold | `#f2b62c` | `--ei-gold` | Borders, progress bars, card glow |
| <img src="./assets/colors/gold-dark.svg" alt="Dark gold" width="96"> | Dark gold | `#825b17` | `--ei-gold-dark` | Scrollbars |
| <img src="./assets/colors/cyan.svg" alt="Cyan" width="96"> | Cyan | `#6ee0f7` | `--ei-cyan-rgb` | Glow of the flight HUD |
| <img src="./assets/colors/carbon.svg" alt="Carbon" width="96"> | Carbon | `#0b0909` | `--ei-carbon` | Darkest background point |
| <img src="./assets/colors/carbon-2.svg" alt="Light carbon" width="96"> | Light carbon | `#1f1515` | `--ei-carbon-2` | Lightest background point |

To change these colors, see [tuning](./docs/INSTALL.md#tuning).

## Preview

Captured on Jellyfin 12.4 (Modern layout) with ElegantFin v26.09.05 and the jf12 companion.

| Desktop | Mobile |
|:---:|:---:|
| <div align="center"><img src="./assets/screenshots/hud-home-desktop.webp" alt="Home — desktop" width="600"><br><strong>Home, with the HUD add-on</strong></div> | <div align="center"><img src="./assets/screenshots/hud-home-mobile.webp" alt="Home — mobile" width="175"></div> |

<details>
<summary><b>💻📱 Without the HUD add-on (base theme)</b></summary>
<br>

| Desktop | Mobile |
|:---:|:---:|
| <div align="center"><img src="./assets/screenshots/login-desktop.webp" alt="Login page — desktop" width="600"><br><strong>Login page</strong></div> | <div align="center"><img src="./assets/screenshots/login-mobile.webp" alt="Login page — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/home-desktop.webp" alt="Home — desktop" width="600"><br><strong>Home</strong></div> | <div align="center"><img src="./assets/screenshots/home-mobile.webp" alt="Home — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/movies-desktop.webp" alt="Movie library — desktop" width="600"><br><strong>Movie library</strong></div> | <div align="center"><img src="./assets/screenshots/movies-mobile.webp" alt="Movie library — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/movie-desktop.webp" alt="Movie page — desktop" width="600"><br><strong>Movie page</strong></div> | <div align="center"><img src="./assets/screenshots/movie-mobile.webp" alt="Movie page — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/series-desktop.webp" alt="TV show page — desktop" width="600"><br><strong>TV show page</strong></div> | <div align="center"><img src="./assets/screenshots/series-mobile.webp" alt="TV show page — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/guide-desktop.webp" alt="TV guide — desktop" width="600"><br><strong>TV guide</strong></div> | <div align="center"><img src="./assets/screenshots/guide-mobile.webp" alt="TV guide — mobile" width="175"></div> |

</details>

<details>
<summary><b>💻📱 With the HUD add-on</b></summary>
<br>

| Desktop | Mobile |
|:---:|:---:|
| <div align="center"><img src="./assets/screenshots/hud-login-desktop.webp" alt="Login page — desktop" width="600"><br><strong>Login page</strong></div> | <div align="center"><img src="./assets/screenshots/hud-login-mobile.webp" alt="Login page — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/hud-home-desktop.webp" alt="Home — desktop" width="600"><br><strong>Home</strong></div> | <div align="center"><img src="./assets/screenshots/hud-home-mobile.webp" alt="Home — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/hud-movies-desktop.webp" alt="Movie library — desktop" width="600"><br><strong>Movie library</strong></div> | <div align="center"><img src="./assets/screenshots/hud-movies-mobile.webp" alt="Movie library — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/hud-movie-desktop.webp" alt="Movie page — desktop" width="600"><br><strong>Movie page</strong></div> | <div align="center"><img src="./assets/screenshots/hud-movie-mobile.webp" alt="Movie page — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/hud-series-desktop.webp" alt="TV show page — desktop" width="600"><br><strong>TV show page</strong></div> | <div align="center"><img src="./assets/screenshots/hud-series-mobile.webp" alt="TV show page — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/hud-guide-desktop.webp" alt="TV guide — desktop" width="600"><br><strong>TV guide</strong></div> | <div align="center"><img src="./assets/screenshots/hud-guide-mobile.webp" alt="TV guide — mobile" width="175"></div> |

</details>

## Installation & Usage

### Option 1 — Server-wide

1. Open **Dashboard → General → Branding**.
2. Paste the following into the **Custom CSS** box:

```css
/* ElegantFin */
@import url("https://cdn.jsdelivr.net/gh/lscambo13/ElegantFin@main/Theme/ElegantFin-jellyfin-theme-build-latest-minified.css");

/* ElegantFin Media Bar add-on: Jellyfin 12 with the Media Bar plugin only
   (on 10.11 it cuts off the movie logo) */
@import url("https://cdn.jsdelivr.net/gh/lscambo13/ElegantFin@main/Theme/assets/add-ons/media-bar-plugin-support-latest-min.css");

/* ElegantFin Jellyfin 12 companion (Jellyfin 12 only) */
@import url("https://cdn.jsdelivr.net/gh/mihaif7/elegantfin-jf12@main/Theme/ElegantFin-jf12-modern-latest.css");

/* ElegantIron */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantIron@main/Theme/ElegantIron-latest.css");

/* ElegantIron HUD add-on (optional) */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantIron@main/Theme/ElegantIron-hud.css");
```

3. Click **Save**, then hard-refresh the page (**Ctrl + F5**).

### Option 2 — Just for you

Paste the same code into **Settings → Display → Custom CSS**.

### Option 3 — Pinned version

To lock a version that will never change, replace the ElegantIron lines with (drop the last two if you don't use the HUD add-on):

```css
/* ElegantIron */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantIron@v1.0.2/Theme/ElegantIron-latest.css");

/* ElegantIron HUD add-on (optional) */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantIron@v1.0.2/Theme/ElegantIron-hud.css");
```

### Option 4 — Without a URL import

Instead of loading ElegantIron from the internet on every visit, you copy its code straight into Jellyfin. Handy if you want to edit the CSS by hand, or keep a copy that never changes on its own (ElegantFin still updates).

1. Open [`ElegantIron-latest.css`](./Theme/ElegantIron-latest.css) and click the **Copy raw file** icon, above the code on the right.
2. In the **Custom CSS** box, keep the `@import` lines of ElegantFin (and of the jf12 companion on Jellyfin 12), but **remove the `@import` line of `ElegantIron-latest.css`**.
3. Paste the code **below the last `@import` line**: the browser ignores an `@import` placed after a rule.
4. Save, then reload the page with Ctrl+F5.

```css
/* 1. All the @import lines first */
@import url("…ElegantFin…");
@import url("…jf12 companion… (Jellyfin 12 only)");
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantIron@main/Theme/ElegantIron-hud.css"); /* if you want the HUD add-on */

/* 2. Then the code copied from ElegantIron-latest.css */
:root {
    --ei-red: hsl(356, 78%, 44%);
    /* … rest of the file … */
```

Keep the HUD add-on as an `@import`: it loads its fonts from the repository.

> **Important:** ElegantIron must always be loaded **after** ElegantFin and the jf12 companion, and the HUD add-on after ElegantIron. If colors stay indigo, check the import order. Keep the theme set to **Dark** in Settings → Display.

All the tuning variables, HUD details and troubleshooting are in the [installation guide](./docs/INSTALL.md).

## Documentation

- [Installation guide](./docs/INSTALL.md) — every install option, HUD add-on, tuning variables, staying in sync with ElegantFin, troubleshooting, project structure
- [Changelog](./CHANGELOG.md)
- [Contributing](./CONTRIBUTING.md)

## Support the Project

If you enjoy ElegantIron, consider starring the repository on GitHub, and give some love to **[ElegantFin](https://github.com/lscambo13/ElegantFin)** too: all the design work is theirs.

## Credits

- **[ElegantFin](https://github.com/lscambo13/ElegantFin)** by [lscambo13](https://github.com/lscambo13): the base theme
- **[ElegantFin for Jellyfin 12](https://github.com/mihaif7/elegantfin-jf12)** by [mihaif7](https://github.com/mihaif7): Modern layout support
- **Orbitron** by Matt McInerney and **Outfit** by the Outfit Project Authors: fonts of the HUD add-on, SIL OFL 1.1
- **Screenshots** show a demo library: open movies by the [Blender Foundation](https://studio.blender.org/films/), *Sita Sings the Blues* by Nina Paley, *Pioneer One*, *The Cosmonaut*, *Nasty Old People*, *Star Wreck* and *Valkaama*. All posters and artwork belong to their authors, under their own open licenses

## Author

| [StarKev](https://github.com/StarKev) |
|---------------------------------------|
| [![StarKev](https://avatars.githubusercontent.com/u/122538129?s=80&v=4)](https://github.com/StarKev) |

## License

Released under the **GNU General Public License v2.0** (GPL-2.0), like ElegantFin. See the [LICENSE](./LICENSE) file for details.

ElegantIron is a fan-made color theme. It is not affiliated with or endorsed by Marvel, Disney, Jellyfin or the ElegantFin authors.
