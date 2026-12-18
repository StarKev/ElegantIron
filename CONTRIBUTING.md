# Contributing to ElegantIron

Thanks for your interest in ElegantIron! Bug reports, ideas and pull requests are welcome.

## Reporting a bug or suggesting an idea

Open an [issue](https://github.com/StarKev/ElegantIron/issues) with:
- your Jellyfin version, its layout (Modern or Legacy) and your client (browser, Android app, webOS…);
- whether the HUD add-on is enabled;
- a screenshot of the problem.

First remove the ElegantIron lines and refresh: if the problem is still there, it comes from [ElegantFin](https://github.com/lscambo13/ElegantFin/issues) and should be reported there.

## Working on the theme

```bash
bash scripts/check-elegantfin.sh     # checks that overridden variables and relied-on classes still exist in ElegantFin
```

- **Only colors here.** Layout, spacing and animations belong to ElegantFin; ElegantIron overrides variables, and adds a rule only when ElegantFin writes a color directly.
- **Comment your code.** Keep the existing style: a banner comment per section (`/* ===== NAME ===== */`) and a short comment above each rule (`/* ----- what it does ----- */`), in French.
- **Don't forget mobile.** Jellyfin runs on phones, tablets, TVs and desktops: check desktop and mobile before opening a pull request.
- **Avoid `!important`.** Use it only when ElegantFin or the jf12 companion already uses it and there is no other way.
- **Keep the add-on optional.** The base theme must work on its own; anything that changes fonts or shapes goes into `ElegantIron-hud.css`.
- **Releases are Git tags.** Each GitHub release (`v1.0.0`, `v1.1.0`…) freezes the whole repository; never move or recreate a published tag.

## After an upgrade

The weekly "ElegantFin watch" action only looks for names in ElegantFin's CSS. It cannot see what Jellyfin itself changes.

- **ElegantFin, jf12 or Media Bar release:** run the action by hand (**Actions → ElegantFin watch → Run workflow**).
- **Media Bar plugin update:** also look at the home page banner (movie logo, buttons), on desktop and phone. The action cannot see a broken layout.
- **Major Jellyfin upgrade:** check by eye, on desktop and phone, with and without the add-on: login, home, a library, a movie page, a show page, video playback ("Skip intro", "Start now").
- **Keyboard (after any of the above):** move with **Tab** and compare with the mouse, element by element. ElegantFin and Jellyfin often write an effect for `:hover` only, and the action cannot see it. Write the `:focus-visible` rule separately, never in the same selector list as `:hover`.
- **Minor Jellyfin update:** nothing to do unless something looks wrong.
- **Long break:** GitHub turns scheduled actions off after 60 days without any commit. Turn it back on from the **Actions** tab.

To be notified of new versions, open [ElegantFin](https://github.com/lscambo13/ElegantFin), [elegantfin-jf12](https://github.com/mihaif7/elegantfin-jf12) and [Jellyfin](https://github.com/jellyfin/jellyfin), then **Watch → Custom → Releases**.

## Pull requests

1. Fork the repository and create a branch.
2. Keep each pull request focused on one change.
3. Describe what changes and why, with before / after screenshots for any visual change.

## License

By contributing, you agree that your contribution is distributed under the [GPL-2.0](LICENSE), like the rest of the project.
