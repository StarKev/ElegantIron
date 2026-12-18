# ElegantIron — Installation guide

**English** · [Français](INSTALL.fr.md)

## Requirements

| Component | Supported versions |
|-----------|--------------------|
| Jellyfin | 10.11 and 12.0 (Modern and Legacy layouts) |
| ElegantFin | v26.09.05 or later |
| Clients | Web browsers, Jellyfin Android app, webOS app |
| Theme mode | `Dark` (Settings → Display → Theme) |

## Installation & Usage

### Option 1 — Whole server (recommended)

1. Open **Dashboard → General → Branding** (Jellyfin 10.11 and later).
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

To lock a version that will never change, replace `@main` with a tag:

```css
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantIron@v1.0.2/Theme/ElegantIron-latest.css");
/* Only if you use the HUD add-on */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantIron@v1.0.2/Theme/ElegantIron-hud.css");
```

### Option 4 — Without a URL import

Instead of loading ElegantIron from the internet on every visit, you copy its code straight into Jellyfin. Handy if you want to edit the CSS by hand, or keep a copy that never changes on its own (ElegantFin still updates).

1. Open [`ElegantIron-latest.css`](../Theme/ElegantIron-latest.css) and click the **Copy raw file** icon, above the code on the right.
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

> **Important:** ElegantIron must always be loaded **after** ElegantFin and the jf12 companion, and the HUD add-on after ElegantIron.

## HUD add-on

`ElegantIron-hud.css` gives Jellyfin the look of a heads-up display:

- **Orbitron** for titles and buttons, **Outfit** for the rest of the text
- gold section titles with a red marker
- red Play buttons with cut corners and a gold edge
- cards with cut corners and a thin gold edge, brighter on hover
- the “Skip intro” button in the same cut-corner style
- [WhisperSubs](https://github.com/GeiserX/whisper-subs) plugin buttons, if installed, in the same style
- red-to-gold progress bars and mini play buttons

The fonts are served from `assets/fonts/` through relative paths: nothing else to install. Both are SIL OFL 1.1 and include French accents.

## Tuning

Override any variable after the imports, for example:

```css
:root {
    --ei-red: hsl(356, 78%, 44%);
    --ei-gold: hsl(42, 88%, 56%);
}
```

### Theme variables

| Variable | Default | What it does |
|----------|---------|--------------|
| `--ei-red` | `hsl(356, 78%, 44%)` | Main accent color |
| `--ei-red-hover` | `hsl(356, 85%, 54%)` | Accent on hover |
| `--ei-red-dark` | `hsl(356, 70%, 26%)` | Submit buttons |
| `--ei-gold` | `hsl(42, 88%, 56%)` | Borders, progress bars, focus outline, card glow |
| `--ei-gold-dark` | `hsl(38, 70%, 30%)` | Scrollbars |
| `--ei-cyan-rgb` | `110 224 247` | Cyan glow at the center of the flight HUD |
| `--ei-carbon` | `#0b0909` | Darkest background point |
| `--ei-carbon-2` | `#1f1515` | Lightest background point |
| `--ei-hud` | SVG pattern | Flight HUD (top right); `none` removes it |
| `--ei-blueprint` | SVG pattern | Design blueprint of the emblem (bottom left); `none` removes it |

If you change `--ei-red` or `--ei-gold`, also update `--ei-red-rgb` or `--ei-gold-rgb` (same color as `R G B` channels) so the glows follow.

### HUD add-on variables

| Variable | Default | What it does |
|----------|---------|--------------|
| `--ei-tech` | `"Orbitron", "Eurostile", "Arial Black", sans-serif` | Font for titles and buttons |
| `--ei-glow` | `0 0 10px` gold | Glow on titles |
| `--ei-cut` | `polygon(...)` | Shape of the cut-corner buttons |
| `--ei-cut-card` | `polygon(...)` | Shape of the cards |

All of ElegantFin's own options (app bar styles, card buttons, resume card size…) still work.

## Staying in sync with ElegantFin

ElegantIron never copies ElegantFin's code: it is imported from its `@main` URL, so every upstream update arrives automatically. The only risk is ElegantFin renaming a color variable, and a GitHub Action watches for it:

| When | What it does |
|------|--------------|
| Every Monday | Downloads the latest ElegantFin and jf12 companion and checks that the variables ElegantIron overrides and the classes it relies on still exist |
| On failure | Opens an issue listing what is missing |
| After a push to `Theme/` | Runs the same check, then purges the jsDelivr cache so the new version is served right away |

Run the check locally with `bash scripts/check-elegantfin.sh`.

## Tested on

- Jellyfin 12.4 web pages (Modern layout), desktop and mobile
- ElegantFin v26.09.05 and the jf12 companion
- Chromium

## Troubleshooting

<details>
<summary><b>The colors are still indigo / blue</b></summary>

> - ElegantIron is loaded before ElegantFin: move its `@import` line below the ElegantFin ones.
> - Your Theme is set to **Light**: switch it to **Dark** in Settings → Display.

</details>

<details>
<summary><b>An update was published but I still see the old version</b></summary>

> - jsDelivr and your browser can keep `@main` in cache for up to a week.
> - On the web, hard-refresh with **Ctrl + F5**. In the apps, sign out and back in.

</details>

<details>
<summary><b>Icons are broken on my LG TV</b></summary>

> Some webOS TVs do not support the modern Material icons used by ElegantFin. Add this at the end of the Custom CSS box:
>
> ```css
> :root {
>     --iconPack: 'Material Icons';
> }
> ```

</details>

<details>
<summary><b>Does it work on Android TV or Jellyfin Media Player?</b></summary>

> - The official Android TV app does not support custom CSS.
> - Jellyfin Media Player (Qt 5) uses an outdated web engine and is not supported by ElegantFin, so not by ElegantIron either.

</details>

<details>
<summary><b>How do I report a bug?</b></summary>

> - First check that the problem is not in ElegantFin itself: remove the ElegantIron lines and refresh. If it persists, report it to [ElegantFin](https://github.com/lscambo13/ElegantFin/issues).
> - Otherwise open an [issue](https://github.com/StarKev/ElegantIron/issues) with a screenshot, your Jellyfin version and your client.

</details>

## Project structure

```text
ElegantIron/
├── .github/
│   └── workflows/
│       └── elegantfin-watch.yml   # weekly ElegantFin compatibility check
├── assets/
│   ├── colors/                    # color swatches of the README
│   ├── fonts/                     # Orbitron and Outfit (HUD add-on)
│   ├── logo.png
│   ├── logo.svg                   # logo source
│   └── screenshots/               # previews, desktop and mobile
├── docs/
│   ├── INSTALL.md
│   └── INSTALL.fr.md
├── scripts/
│   └── check-elegantfin.sh
├── Theme/
│   ├── ElegantIron-hud.css        # optional add-on
│   └── ElegantIron-latest.css     # the theme
├── CHANGELOG.md
├── CONTRIBUTING.md
├── elegantiron.yaml               # awesome-jellyfin entry
├── LICENSE
├── README.md
└── README.fr.md
```
