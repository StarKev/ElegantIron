# v1.0.2 — Keyboard navigation and scrollbars

**English** · [Français](#français)

- Fixed: keyboard navigation (Tab) now looks like mouse hover (buttons, header icons, posters, list rows, login, "Skip intro", HUD buttons)
- Fixed: without the HUD add-on, hovering "Skip intro" showed white text on a white button
- Fixed: the settings page and side menu now show where you are with Tab
- Fixed: the filter sections show where you are with Tab; the episode count badge is red instead of blue
- HUD add-on: the multi-select overlay follows the cut-corner shape
- HUD add-on: the red buttons (Play, submit, "Skip intro") get their gold outline only on hover or Tab; the outline follows the two cut corners
- HUD add-on: actor portraits and episode thumbnails get the same cut-corner frame as posters; focused buttons show a single frame
- HUD add-on: every card title uses Orbitron (posters, landscape thumbnails, actors), not only vertical posters
- HUD add-on: the dark buttons get the same gold frame on hover as on Tab; the banner "Play" button behaves like "Play" on a movie page; the Tab ring of the banner buttons and the "filter active" dot use the theme colours
- HUD add-on: the other buttons get the same golden glow as "Play"; banner arrows and controls have a gold Tab ring instead of white
- Keyboard: gold frame on fields and drop-down lists, gold ring on position and volume sliders; settings pages of Jellyfin 12 no longer show a light rectangle on the focused button
- Keyboard: gold ring on the last elements that had none or a white one (summary "more" arrow, Jellyfin Enhanced and Seerr buttons, file picker)
- Keyboard: gold ring on the "Sort", "Filter" and "⋮" buttons of folder lists; the subtitle preview and Jellyfin Enhanced notifications use the theme colours
- Jellyfin Enhanced panel and avatar gallery in the theme colours, with a gold Tab ring; hover frame on the "Also available on" buttons
- Seerr "Request" button: gold frame and glow on hover and Tab
- Scrollbars take the theme colours again (Jellyfin's dark theme greyed them), and the filter panel looks like the other menus
- Guides: the ElegantFin Media Bar add-on is for Jellyfin 12; option 4 explained step by step (the previous wording could disable the HUD add-on)
- ElegantFin check watches more classes; jsDelivr purge retries on failure
- What to check after an upgrade, in CONTRIBUTING.md

---

# Français

- Corrigé : la navigation au clavier (Tab) a maintenant le même rendu que le survol à la souris (boutons, icônes du haut, affiches, lignes de liste, connexion, « Passer l'intro », boutons du HUD)
- Corrigé : sans l'extension HUD, le survol de « Passer l'intro » affichait un texte blanc sur un bouton blanc
- Corrigé : la page des paramètres et le menu latéral montrent maintenant où l'on est avec Tab
- Corrigé : les sections des filtres montrent où l'on est avec Tab ; la pastille du nombre d'épisodes est rouge au lieu de bleue
- Extension HUD : le voile de sélection multiple suit la forme à coins coupés
- Extension HUD : les boutons rouges (Lecture, valider, « Passer l'intro ») n'ont leur contour or qu'au survol ou au Tab ; le contour suit les deux coins coupés
- Extension HUD : les portraits d'acteurs et les vignettes d'épisodes prennent le même cadre à coins coupés que les affiches ; un seul cadre sur les boutons visés
- Extension HUD : tous les titres sous les cartes sont en Orbitron (affiches, vignettes horizontales, acteurs), plus seulement les affiches verticales
- Extension HUD : les boutons sombres ont le même cadre or au survol qu'au Tab ; le « Play » de la bannière réagit comme « Lire » sur une fiche ; l'anneau du Tab des boutons de la bannière et le point « filtre actif » sont aux couleurs du thème
- Extension HUD : les autres boutons ont la même lueur dorée que « Lire » ; les flèches et commandes de la bannière ont un anneau or au Tab au lieu de blanc
- Clavier : cadre or sur les champs et listes déroulantes, anneau or sur les curseurs de position et de volume ; les pages de réglages de Jellyfin 12 n'affichent plus de rectangle clair sur le bouton visé
- Clavier : anneau or sur les derniers éléments sans repère ou entourés de blanc (flèche « voir plus » du résumé, boutons Jellyfin Enhanced et Seerr, choix de fichier)
- Clavier : anneau or sur les boutons « Trier », « Filtrer » et « ⋮ » des listes ; l'aperçu des sous-titres et les notifications Jellyfin Enhanced sont aux couleurs du thème
- Panneau Jellyfin Enhanced et galerie d'avatars aux couleurs du thème, avec anneau or au Tab ; cadre au survol sur les boutons « Également disponible sur »
- Bouton « Demander » de Seerr : cadre et lueur or au survol et au Tab
- Les barres de défilement reprennent les couleurs du thème (le thème sombre de Jellyfin les grisait), et le panneau des filtres ressemble aux autres menus
- Guides : l'extension Media Bar d'ElegantFin est réservée à Jellyfin 12 ; option 4 expliquée pas à pas (l'ancienne formulation pouvait désactiver le HUD)
- Le contrôle ElegantFin surveille plus de classes ; la purge jsDelivr réessaie en cas d'échec
- Ce qu'il faut vérifier après une mise à jour, dans CONTRIBUTING.md

---

# v1.0.1 — Login page and button fixes

**English** · [Français](#français-1)

## HUD add-on (`ElegantIron-hud.css`)

- Login page: the title drawn by ElegantFin (“Sign in to continue”) now uses Orbitron in gold
- Login page: the title is slightly smaller so it stays on one line, including above the narrow manual login form
- Play and submit buttons: the gold glow on hover now shows (it was clipped away by the cut corners)

## Project

- The weekly ElegantFin check now also watches the two login form classes
- Updated login screenshots

---

# Français

## Extension HUD (`ElegantIron-hud.css`)

- Page de connexion : le titre dessiné par ElegantFin (« Sign in to continue ») est maintenant en Orbitron doré
- Page de connexion : titre un peu plus petit pour tenir sur une seule ligne, y compris au-dessus du formulaire manuel étroit
- Boutons Lecture et de validation : la lueur dorée au survol s'affiche enfin (les coins coupés la masquaient)

## Projet

- La vérification hebdomadaire d'ElegantFin surveille aussi les deux classes des formulaires de connexion
- Captures de la page de connexion mises à jour

---

# v1.0.0 — First release

**English** · [Français](#français-2)

## Theme

- Carbon gradient background with a gold glow (top right) and a red glow (bottom left)
- Two SVG watermarks: a flight HUD with a cyan glow (top right) and the design blueprint of the bow-tie emblem (bottom left), scaled down on mobile
- Deep red accent with gold borders on Play buttons, active tabs and checkboxes
- Gold resume bars and player seek bar (Jellyfin 12 paints them with the primary color, now forced to gold)
- Gold outline and glow on hovered cards
- Header, drawer, menus, borders and tables tinted dark red
- Login box and backdrop veil recolored (ElegantFin writes them in navy blue)
- Transparent band under movie and show artwork (Jellyfin 12)
- Gold scrollbars
- Tuning variables (`--ei-*`)

## HUD add-on (`ElegantIron-hud.css`)

- Orbitron for titles and buttons, Outfit for body text (SIL OFL 1.1, served from `assets/fonts/`)
- Gold section titles with a red marker
- Red Play and submit buttons with cut corners and a gold edge
- Cards with cut corners and a thin gold edge, brighter on hover
- “Skip intro” button in the same cut-corner style
- WhisperSubs plugin: “Subtitles” button and “Translate into…” list in the same cut-corner style
- Red-to-gold progress bars and mini play buttons, on desktop and mobile

## Project

- Original logo: silver reactor with eight teeth, a bright cyan core and a glowing bow tie
- Weekly ElegantFin compatibility check (GitHub Action)
- Entry for awesome-jellyfin (`elegantiron.yaml`) with accent, gold and watermark settings
- Screenshots on Jellyfin 12.4, desktop and mobile

---

# Français

## Thème

- Fond dégradé carbone avec une lueur dorée (en haut à droite) et une lueur rouge (en bas à gauche)
- Deux filigranes en SVG : affichage de vol avec une lueur cyan (en haut à droite) et le plan de conception de l'emblème au nœud papillon (en bas à gauche), réduits sur mobile
- Accent rouge profond bordé d'or sur les boutons Lecture, les onglets actifs et les cases à cocher
- Barres de reprise et barre de lecture dorées (Jellyfin 12 les peint avec la couleur primaire, l'or est maintenant forcé)
- Contour et lueur dorés au survol des cartes
- En-tête, menu latéral, menus, bordures et tableaux teintés rouge sombre
- Cadre de connexion et voile de l'image de fond recolorés (ElegantFin les écrit en bleu nuit)
- Bande transparente sous l'image des films et séries (Jellyfin 12)
- Barres de défilement dorées
- Variables de personnalisation (`--ei-*`)

## Extension HUD (`ElegantIron-hud.css`)

- Orbitron pour les titres et les boutons, Outfit pour le texte (SIL OFL 1.1, servies depuis `assets/fonts/`)
- Titres de sections dorés avec un repère rouge
- Boutons Lecture et de validation rouges à coins coupés, bordés d'or
- Cartes à coins coupés avec un fin liseré or, plus vif au survol
- Bouton « Passer l'intro » dans le même style à coins coupés
- Plugin WhisperSubs : bouton « Subtitles » et liste « Translate into… » dans le même style à coins coupés
- Barres de progression et mini boutons lecture du rouge vers l'or, sur ordinateur et mobile

## Projet

- Logo original : réacteur argent à huit dents, cœur cyan lumineux et nœud papillon brillant
- Vérification hebdomadaire de compatibilité avec ElegantFin (GitHub Action)
- Fiche awesome-jellyfin (`elegantiron.yaml`) avec réglages d'accent, d'or et de filigranes
- Captures sur Jellyfin 12.4, ordinateur et mobile
