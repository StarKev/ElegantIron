<div align="center">

<h1 align="center">
<br>
<a href="https://github.com/StarKev"><img src="./assets/logo.png" alt="Icône ElegantIron" width="140"></a>
<br>
<b>ElegantIron</b>
<br>
</h1>

[English](./README.md) · **Français**

[![Version](https://img.shields.io/badge/version-1.0.2-C81924.svg)](https://github.com/StarKev/ElegantIron/releases)
[![Jellyfin](https://img.shields.io/badge/Jellyfin-10.11%20%7C%2012-00A4DC.svg)](https://jellyfin.org/)
[![ElegantFin](https://img.shields.io/badge/ElegantFin-v26.09.05%2B-F2B62C.svg)](https://github.com/lscambo13/ElegantFin)
[![jsDelivr](https://img.shields.io/jsdelivr/gh/hm/StarKev/ElegantIron?label=jsDelivr%20hits&color=C81924)](https://www.jsdelivr.com/package/gh/StarKev/ElegantIron)
[![Licence](https://img.shields.io/badge/licence-GPL--2.0-lightgrey.svg)](./LICENSE)

[**Installer**](#installation--utilisation) · [**Fonctionnalités**](#fonctionnalités) · [**Couleurs**](#couleurs) · [**Documentation**](#documentation) · [**Changelog**](./CHANGELOG.md)

</div>

---

## Description

**ElegantIron** est un thème de couleurs rouge et or pour **Jellyfin**, inspiré de l'armure et de l'affichage tête haute d'Iron Man, construit comme une couche par-dessus **[ElegantFin](https://github.com/lscambo13/ElegantFin)**.

Il ne copie ni ne remplace ElegantFin : il redéfinit seulement ses variables de couleur. La mise en page, les animations et les correctifs viennent toujours d'ElegantFin, donc ses mises à jour continuent d'arriver automatiquement. ElegantIron est un thème de fan et ne contient aucun logo ni visuel officiel.

## Fonctionnement

1. **ElegantFin** donne à Jellyfin sa mise en page moderne.
2. Le **[compagnon jf12](https://github.com/mihaif7/elegantfin-jf12)** l'adapte à l'affichage Moderne de Jellyfin 12.
3. **ElegantIron**, chargé en dernier, recolore tout en rouge et or et ajoute deux filigranes. L'**extension HUD** optionnelle va plus loin avec des polices techniques et des boutons et des cartes à coins coupés.

## Fonctionnalités

| # | Fonctionnalité | Description |
|---|----------------|-------------|
| 1 | Fond carbone | Dégradé noir chaud avec une lueur dorée (en haut à droite) et une lueur rouge (en bas à gauche) |
| 2 | Filigranes | Affichage de vol avec une lueur cyan (en haut à droite : cap, altitude et assiette) et le plan de conception de l'emblème au nœud papillon (en bas à gauche), dessinés en SVG et réduits sur mobile |
| 3 | Accent rouge | Boutons Lecture, onglets actifs et cases à cocher en rouge profond, bordés d'or |
| 4 | Progression dorée | Barres de reprise et barre de lecture du lecteur en or |
| 5 | Survol des cartes | Contour doré et lueur douce sur les affiches (desktop) |
| 6 | Surfaces assorties | En-tête, menu latéral, menus, cadre de connexion, bordures et tableaux teintés rouge sombre |
| 7 | Extension HUD | Titres en Orbitron, texte en Outfit, boutons et cartes à coins coupés, liseré or vif au survol |
| 8 | Personnalisation | Quelques variables `--ei-*` recolorent tout le thème |
| 9 | Léger | ~170 lignes, aucune image à télécharger, aucun JavaScript |

## Couleurs

| Aperçu | Couleur | Code | Variable | Utilisation |
|:---:|---|---|---|---|
| <img src="./assets/colors/red.svg" alt="Rouge" width="96"> | Rouge | `#c81924` | `--ei-red` | Accent principal : boutons Lecture, onglets actifs |
| <img src="./assets/colors/red-hover.svg" alt="Rouge survol" width="96"> | Rouge survol | `#ed2633` | `--ei-red-hover` | Accent au survol |
| <img src="./assets/colors/red-dark.svg" alt="Rouge sombre" width="96"> | Rouge sombre | `#71141a` | `--ei-red-dark` | Boutons de validation |
| <img src="./assets/colors/gold.svg" alt="Or" width="96"> | Or | `#f2b62c` | `--ei-gold` | Bordures, barres de progression, lueur des cartes |
| <img src="./assets/colors/gold-dark.svg" alt="Or sombre" width="96"> | Or sombre | `#825b17` | `--ei-gold-dark` | Barres de défilement |
| <img src="./assets/colors/cyan.svg" alt="Cyan" width="96"> | Cyan | `#6ee0f7` | `--ei-cyan-rgb` | Lueur de l'affichage de vol |
| <img src="./assets/colors/carbon.svg" alt="Carbone" width="96"> | Carbone | `#0b0909` | `--ei-carbon` | Point le plus sombre du fond |
| <img src="./assets/colors/carbon-2.svg" alt="Carbone clair" width="96"> | Carbone clair | `#1f1515` | `--ei-carbon-2` | Point le plus clair du fond |

Pour changer ces couleurs, voyez la [personnalisation](./docs/INSTALL.fr.md#personnalisation).

## Aperçu

Capturé sur Jellyfin 12.4 (affichage Moderne) avec ElegantFin v26.09.05 et le compagnon jf12.

| Ordinateur | Mobile |
|:---:|:---:|
| <div align="center"><img src="./assets/screenshots/hud-home-desktop.webp" alt="Accueil — ordinateur" width="600"><br><strong>Accueil, avec l'extension HUD</strong></div> | <div align="center"><img src="./assets/screenshots/hud-home-mobile.webp" alt="Accueil — mobile" width="175"></div> |

<details>
<summary><b>💻📱 Sans l'extension HUD (thème de base)</b></summary>
<br>

| Ordinateur | Mobile |
|:---:|:---:|
| <div align="center"><img src="./assets/screenshots/login-desktop.webp" alt="Page de connexion — ordinateur" width="600"><br><strong>Page de connexion</strong></div> | <div align="center"><img src="./assets/screenshots/login-mobile.webp" alt="Page de connexion — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/home-desktop.webp" alt="Accueil — ordinateur" width="600"><br><strong>Accueil</strong></div> | <div align="center"><img src="./assets/screenshots/home-mobile.webp" alt="Accueil — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/movies-desktop.webp" alt="Bibliothèque de films — ordinateur" width="600"><br><strong>Bibliothèque de films</strong></div> | <div align="center"><img src="./assets/screenshots/movies-mobile.webp" alt="Bibliothèque de films — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/movie-desktop.webp" alt="Fiche d'un film — ordinateur" width="600"><br><strong>Fiche d'un film</strong></div> | <div align="center"><img src="./assets/screenshots/movie-mobile.webp" alt="Fiche d'un film — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/series-desktop.webp" alt="Fiche d'une série — ordinateur" width="600"><br><strong>Fiche d'une série</strong></div> | <div align="center"><img src="./assets/screenshots/series-mobile.webp" alt="Fiche d'une série — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/guide-desktop.webp" alt="Guide TV — ordinateur" width="600"><br><strong>Guide TV</strong></div> | <div align="center"><img src="./assets/screenshots/guide-mobile.webp" alt="Guide TV — mobile" width="175"></div> |

</details>

<details>
<summary><b>💻📱 Avec l'extension HUD</b></summary>
<br>

| Ordinateur | Mobile |
|:---:|:---:|
| <div align="center"><img src="./assets/screenshots/hud-login-desktop.webp" alt="Page de connexion — ordinateur" width="600"><br><strong>Page de connexion</strong></div> | <div align="center"><img src="./assets/screenshots/hud-login-mobile.webp" alt="Page de connexion — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/hud-home-desktop.webp" alt="Accueil — ordinateur" width="600"><br><strong>Accueil</strong></div> | <div align="center"><img src="./assets/screenshots/hud-home-mobile.webp" alt="Accueil — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/hud-movies-desktop.webp" alt="Bibliothèque de films — ordinateur" width="600"><br><strong>Bibliothèque de films</strong></div> | <div align="center"><img src="./assets/screenshots/hud-movies-mobile.webp" alt="Bibliothèque de films — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/hud-movie-desktop.webp" alt="Fiche d'un film — ordinateur" width="600"><br><strong>Fiche d'un film</strong></div> | <div align="center"><img src="./assets/screenshots/hud-movie-mobile.webp" alt="Fiche d'un film — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/hud-series-desktop.webp" alt="Fiche d'une série — ordinateur" width="600"><br><strong>Fiche d'une série</strong></div> | <div align="center"><img src="./assets/screenshots/hud-series-mobile.webp" alt="Fiche d'une série — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/hud-guide-desktop.webp" alt="Guide TV — ordinateur" width="600"><br><strong>Guide TV</strong></div> | <div align="center"><img src="./assets/screenshots/hud-guide-mobile.webp" alt="Guide TV — mobile" width="175"></div> |

</details>

## Installation & utilisation

### Option 1 — Pour tout le serveur

1. Ouvrez **Tableau de bord → Général → Personnalisation**.
2. Collez ceci dans la case **CSS personnalisé** :

```css
/* ElegantFin */
@import url("https://cdn.jsdelivr.net/gh/lscambo13/ElegantFin@main/Theme/ElegantFin-jellyfin-theme-build-latest-minified.css");

/* Extension Media Bar d'ElegantFin : Jellyfin 12 avec le plugin Media Bar uniquement
   (sur 10.11, elle coupe le logo du film) */
@import url("https://cdn.jsdelivr.net/gh/lscambo13/ElegantFin@main/Theme/assets/add-ons/media-bar-plugin-support-latest-min.css");

/* Compagnon Jellyfin 12 d'ElegantFin (Jellyfin 12 uniquement) */
@import url("https://cdn.jsdelivr.net/gh/mihaif7/elegantfin-jf12@main/Theme/ElegantFin-jf12-modern-latest.css");

/* ElegantIron */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantIron@main/Theme/ElegantIron-latest.css");

/* Extension HUD d'ElegantIron (optionnelle) */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantIron@main/Theme/ElegantIron-hud.css");
```

3. Cliquez sur **Enregistrer**, puis rafraîchissez de force la page (**Ctrl + F5**).

### Option 2 — Pour votre compte uniquement

Collez le même code dans **Paramètres → Affichage → CSS personnalisé**.

### Option 3 — Version figée

Pour bloquer une version qui ne changera plus, remplacez les lignes d'ElegantIron par celles-ci (retirez les deux dernières sans l'extension HUD) :

```css
/* ElegantIron */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantIron@v1.0.2/Theme/ElegantIron-latest.css");

/* Extension HUD d'ElegantIron (optionnelle) */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantIron@v1.0.2/Theme/ElegantIron-hud.css");
```

### Option 4 — Sans import par URL

Au lieu de charger ElegantIron depuis internet à chaque visite, vous copiez son code directement dans Jellyfin. Pratique pour modifier le CSS à la main ou garder une copie qui ne change pas toute seule (ElegantFin continue d'évoluer).

1. Ouvrez [`ElegantIron-latest.css`](./Theme/ElegantIron-latest.css) et cliquez sur l'icône **Copy raw file**, au-dessus du code à droite.
2. Dans la case **CSS personnalisé**, gardez les lignes `@import` d'ElegantFin (et du compagnon jf12 sur Jellyfin 12), mais **retirez la ligne `@import` d'`ElegantIron-latest.css`**.
3. Collez le code **sous la dernière ligne `@import`** : le navigateur ignore un `@import` placé après une règle.
4. Enregistrez, puis rechargez la page avec Ctrl+F5.

```css
/* 1. D'abord toutes les lignes @import */
@import url("…ElegantFin…");
@import url("…compagnon jf12… (Jellyfin 12 uniquement)");
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantIron@main/Theme/ElegantIron-hud.css"); /* si vous voulez l'extension HUD */

/* 2. Ensuite le code copié depuis ElegantIron-latest.css */
:root {
    --ei-red: hsl(356, 78%, 44%);
    /* … reste du fichier … */
```

Gardez l'extension HUD en `@import` : elle charge ses polices depuis le dépôt.

> **Important :** ElegantIron doit toujours être chargé **après** ElegantFin et le compagnon jf12, et l'extension HUD après ElegantIron. Si les couleurs restent indigo, vérifiez l'ordre des imports. Gardez le thème sur **Sombre** dans Paramètres → Affichage.

Toutes les variables, le détail de l'extension HUD et le dépannage sont dans le [guide d'installation](./docs/INSTALL.fr.md).

## Documentation

- [Guide d'installation](./docs/INSTALL.fr.md) — toutes les options d'installation, extension HUD, variables, suivi des mises à jour d'ElegantFin, dépannage, structure du projet
- [Changelog](./CHANGELOG.md)
- [Contribuer](./CONTRIBUTING.md)

## Soutenir le projet

Si ElegantIron vous plaît, pensez à mettre une étoile au dépôt GitHub, et à soutenir aussi **[ElegantFin](https://github.com/lscambo13/ElegantFin)** : tout le travail de design vient de lui.

## Crédits

- **[ElegantFin](https://github.com/lscambo13/ElegantFin)** par [lscambo13](https://github.com/lscambo13) : le thème de base
- **[ElegantFin for Jellyfin 12](https://github.com/mihaif7/elegantfin-jf12)** par [mihaif7](https://github.com/mihaif7) : la prise en charge de l'affichage Moderne
- **Orbitron** par Matt McInerney et **Outfit** par les auteurs du projet Outfit : polices de l'extension HUD, SIL OFL 1.1
- Les **captures** montrent une bibliothèque de démonstration : les films libres de la [Blender Foundation](https://studio.blender.org/films/), *Sita Sings the Blues* de Nina Paley, *Pioneer One*, *The Cosmonaut*, *Nasty Old People*, *Star Wreck* et *Valkaama*. Les affiches et visuels appartiennent à leurs auteurs, sous leurs licences libres respectives

## Auteur

| [StarKev](https://github.com/StarKev) |
|---------------------------------------|
| [![StarKev](https://avatars.githubusercontent.com/u/122538129?s=80&v=4)](https://github.com/StarKev) |

## Licence

Distribué sous **GNU General Public License v2.0** (GPL-2.0), comme ElegantFin. Voir le fichier [LICENSE](./LICENSE).

ElegantIron est un thème de couleurs créé par un fan. Il n'est ni affilié ni approuvé par Marvel, Disney, Jellyfin ou les auteurs d'ElegantFin.
