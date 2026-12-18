# ElegantIron — Guide d'installation

[English](INSTALL.md) · **Français**

## Prérequis

| Composant | Versions prises en charge |
|-----------|---------------------------|
| Jellyfin | 10.11 et 12.0 (affichages Moderne et Legacy) |
| ElegantFin | v26.09.05 ou plus récent |
| Clients | Navigateurs web, application Android Jellyfin, application webOS |
| Mode du thème | `Sombre` (Paramètres → Affichage → Thème) |

## Installation & utilisation

### Option 1 — Pour tout le serveur (recommandé)

1. Ouvrez **Tableau de bord → Général → Personnalisation** (Jellyfin 10.11 et plus).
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

Pour bloquer une version qui ne changera plus, remplacez `@main` par un tag :

```css
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantIron@v1.0.2/Theme/ElegantIron-latest.css");
/* Seulement si vous utilisez l'extension HUD */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantIron@v1.0.2/Theme/ElegantIron-hud.css");
```

### Option 4 — Sans import par URL

Au lieu de charger ElegantIron depuis internet à chaque visite, vous copiez son code directement dans Jellyfin. Pratique pour modifier le CSS à la main ou garder une copie qui ne change pas toute seule (ElegantFin continue d'évoluer).

1. Ouvrez [`ElegantIron-latest.css`](../Theme/ElegantIron-latest.css) et cliquez sur l'icône **Copy raw file**, au-dessus du code à droite.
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

> **Important :** ElegantIron doit toujours être chargé **après** ElegantFin et le compagnon jf12, et l'extension HUD après ElegantIron.

## Extension HUD

`ElegantIron-hud.css` donne à Jellyfin l'allure d'un affichage tête haute :

- **Orbitron** pour les titres et les boutons, **Outfit** pour le reste du texte
- titres de sections dorés avec un repère rouge
- boutons Lecture rouges à coins coupés, bordés d'or
- cartes à coins coupés avec un fin liseré or, plus vif au survol
- bouton « Passer l'intro » dans le même style à coins coupés
- boutons du plugin [WhisperSubs](https://github.com/GeiserX/whisper-subs), s'il est installé, dans le même style
- barres de progression et mini boutons lecture du rouge vers l'or

Les polices sont servies depuis `assets/fonts/` par des chemins relatifs : rien d'autre à installer. Les deux sont sous licence SIL OFL 1.1 et contiennent les accents français.

## Personnalisation

Redéfinissez n'importe quelle variable après les imports, par exemple :

```css
:root {
    --ei-red: hsl(356, 78%, 44%);
    --ei-gold: hsl(42, 88%, 56%);
}
```

### Variables du thème

| Variable | Défaut | Rôle |
|----------|--------|------|
| `--ei-red` | `hsl(356, 78%, 44%)` | Couleur d'accent principale |
| `--ei-red-hover` | `hsl(356, 85%, 54%)` | Accent au survol |
| `--ei-red-dark` | `hsl(356, 70%, 26%)` | Boutons de validation |
| `--ei-gold` | `hsl(42, 88%, 56%)` | Bordures, barres de progression, contour de focus, lueur des cartes |
| `--ei-gold-dark` | `hsl(38, 70%, 30%)` | Barres de défilement |
| `--ei-cyan-rgb` | `110 224 247` | Lueur cyan au centre de l'affichage de vol |
| `--ei-carbon` | `#0b0909` | Point le plus sombre du fond |
| `--ei-carbon-2` | `#1f1515` | Point le plus clair du fond |
| `--ei-hud` | Motif SVG | Affichage de vol (en haut à droite) ; `none` le retire |
| `--ei-blueprint` | Motif SVG | Plan de conception de l'emblème (en bas à gauche) ; `none` le retire |

Si vous changez `--ei-red` ou `--ei-gold`, mettez aussi à jour `--ei-red-rgb` ou `--ei-gold-rgb` (même couleur en canaux `R G B`) pour que les lueurs suivent.

### Variables de l'extension HUD

| Variable | Défaut | Rôle |
|----------|--------|------|
| `--ei-tech` | `"Orbitron", "Eurostile", "Arial Black", sans-serif` | Police des titres et des boutons |
| `--ei-glow` | `0 0 10px` or | Lueur des titres |
| `--ei-cut` | `polygon(...)` | Forme des boutons à coins coupés |
| `--ei-cut-card` | `polygon(...)` | Forme des cartes |

Toutes les options d'ElegantFin (styles de barre, boutons des cartes, taille des cartes de reprise…) fonctionnent toujours.

## Suivre les mises à jour d'ElegantFin

ElegantIron ne copie jamais le code d'ElegantFin : on l'importe depuis son URL `@main`, donc chaque mise à jour arrive automatiquement. Le seul risque, c'est qu'ElegantFin renomme une variable de couleur, et une GitHub Action le surveille :

| Quand | Ce qu'elle fait |
|-------|-----------------|
| Chaque lundi | Télécharge la dernière version d'ElegantFin et du compagnon jf12 et vérifie que les variables redéfinies et les classes utilisées par ElegantIron existent toujours |
| En cas d'échec | Ouvre une issue avec la liste des éléments manquants |
| Après un push dans `Theme/` | Lance la même vérification, puis vide le cache jsDelivr pour servir tout de suite la nouvelle version |

Pour lancer la vérification en local : `bash scripts/check-elegantfin.sh`.

## Testé sur

- Pages web de Jellyfin 12.4 (affichage Moderne), ordinateur et mobile
- ElegantFin v26.09.05 et le compagnon jf12
- Chromium

## Dépannage

<details>
<summary><b>Les couleurs restent indigo / bleues</b></summary>

> - ElegantIron est chargé avant ElegantFin : déplacez sa ligne `@import` sous celles d'ElegantFin.
> - Votre thème est sur **Clair** : passez-le sur **Sombre** dans Paramètres → Affichage.

</details>

<details>
<summary><b>Une mise à jour est sortie mais je vois encore l'ancienne version</b></summary>

> - jsDelivr et votre navigateur peuvent garder `@main` en cache jusqu'à une semaine.
> - Sur le web, rafraîchissez de force avec **Ctrl + F5**. Dans les applications, déconnectez-vous puis reconnectez-vous.

</details>

<details>
<summary><b>Les icônes sont cassées sur ma TV LG</b></summary>

> Certaines TV webOS ne gèrent pas les icônes Material modernes utilisées par ElegantFin. Ajoutez ceci à la fin de la case CSS personnalisé :
>
> ```css
> :root {
>     --iconPack: 'Material Icons';
> }
> ```

</details>

<details>
<summary><b>Est-ce que ça marche sur Android TV ou Jellyfin Media Player ?</b></summary>

> - L'application officielle Android TV ne prend pas en charge le CSS personnalisé.
> - Jellyfin Media Player (Qt 5) utilise un moteur web dépassé et n'est pas pris en charge par ElegantFin, donc pas par ElegantIron non plus.

</details>

<details>
<summary><b>Comment signaler un bug ?</b></summary>

> - Vérifiez d'abord que le problème ne vient pas d'ElegantFin : retirez les lignes d'ElegantIron et rafraîchissez. S'il persiste, signalez-le à [ElegantFin](https://github.com/lscambo13/ElegantFin/issues).
> - Sinon, ouvrez une [issue](https://github.com/StarKev/ElegantIron/issues) avec une capture, votre version de Jellyfin et votre client.

</details>

## Structure du projet

```text
ElegantIron/
├── .github/
│   └── workflows/
│       └── elegantfin-watch.yml   # vérification hebdomadaire avec ElegantFin
├── assets/
│   ├── colors/                    # pastilles de couleur du README
│   ├── fonts/                     # Orbitron et Outfit (extension HUD)
│   ├── logo.png
│   ├── logo.svg                   # source du logo
│   └── screenshots/               # aperçus, ordinateur et mobile
├── docs/
│   ├── INSTALL.md
│   └── INSTALL.fr.md
├── scripts/
│   └── check-elegantfin.sh
├── Theme/
│   ├── ElegantIron-hud.css        # extension optionnelle
│   └── ElegantIron-latest.css     # le thème
├── CHANGELOG.md
├── CONTRIBUTING.md
├── elegantiron.yaml               # fiche awesome-jellyfin
├── LICENSE
├── README.md
└── README.fr.md
```
