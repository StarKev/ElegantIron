#!/usr/bin/env bash
# ======================== CONFIGURATION ========================
set -euo pipefail

# Lus directement sur GitHub : jsDelivr refuse parfois (403) les serveurs de GitHub Actions
UPSTREAM_URLS=(
    "https://raw.githubusercontent.com/lscambo13/ElegantFin/main/Theme/ElegantFin-jellyfin-theme-build-latest-minified.css"
    "https://raw.githubusercontent.com/mihaif7/elegantfin-jf12/main/Theme/ElegantFin-jf12-modern-latest.css"
)
# Classes d'ElegantFin / jf12 sur lesquelles le thème et l'extension HUD s'appuient
UPSTREAM_CLASSES=(
    backgroundContainer withBackdrop loginPage detailRibbon skip-button itemProgressBarForeground
    nameContainer parentName cardScalable visualCardBox cardOverlayFab-primary detailButton btnPlay
    manualLoginForm visualLoginForm
    card-hoverable cardOverlayContainer cardOverlayButton-hover headerButton paper-icon-button-light
    sectionTitleTextButton emby-tab-button button-link listItem upNextContainer btnStartNow
    detail-button favorite-button MuiPopover-paper
)
THEME_FILE="${1:-Theme/ElegantIron-latest.css}"
shift || true
UPSTREAM_FILES=("$@")
# =================================================


# ======================== FONCTIONS ========================
# --------------------- Récupération du CSS d'ElegantFin et du compagnon jf12 ---------------------
fetch_upstream() {
    if (( ${#UPSTREAM_FILES[@]} )); then
        cat "${UPSTREAM_FILES[@]}"
    else
        for url in "${UPSTREAM_URLS[@]}"; do
            # --retry-all-errors : une coupure passagère du CDN ne doit pas faire échouer le contrôle
            if ! curl -fsSL --retry 5 --retry-delay 5 --retry-all-errors "$url"; then
                echo "Téléchargement impossible : $url" >&2
                return 1 # sans ça, un échec passerait inaperçu dans la boucle
            fi
            echo
        done
    fi
}

# --------------------- Variables redéfinies par ElegantIron (hors --ei-*) ---------------------
theme_variables() {
    grep -oE '^\s*--[A-Za-z0-9-]+:' "$THEME_FILE" | tr -d ' :' | grep -v '^--ei-' | sort -u
}
# =================================================


# ======================== VÉRIFICATION ========================
upstream_css="$(fetch_upstream)"
version="$(grep -oE 'ElegantFin v[0-9]+\.[0-9]+\.[0-9]+' <<< "$upstream_css" | head -n 1 || true)"
echo "Version d'ElegantFin : ${version:-inconnue}"
echo "version=${version:-inconnue}" >> "${GITHUB_OUTPUT:-/dev/null}"

missing=()
while read -r var; do
    # Une variable absente des deux fichiers veut dire qu'elle a été renommée ou supprimée
    grep -qE -- "${var}:" <<< "$upstream_css" || missing+=("$var")
done < <(theme_variables)

for class in "${UPSTREAM_CLASSES[@]}"; do
    grep -qE -- "[.#]${class}([^A-Za-z0-9_-]|$)" <<< "$upstream_css" || missing+=("classe ${class}")
done

if (( ${#missing[@]} )); then
    echo "Variables ou classes introuvables chez ElegantFin / jf12 :"
    printf '  %s\n' "${missing[@]}"
    printf '%s\n' "${missing[@]}" > missing-variables.txt
    exit 1
fi

echo "Toutes les variables et classes surveillées existent toujours."
# =================================================
