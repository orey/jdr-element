#!/usr/bin/env bash
# Extrait les illustrations de votre PDF original d'ELEMENT Free Edition (v1.3)
# et les range dans images/ sous les noms attendus par element-fr.tex.
# Prérequis : poppler-utils (pdfimages) et ImageMagick (convert ou magick).
# Usage : ./extraire-images.sh /chemin/vers/2025_ELEMENT_-_Free_Edition.pdf
set -euo pipefail

PDF="${1:?Usage : $0 ELEMENT_Free_Edition.pdf}"
HERE="$(cd "$(dirname "$0")" && pwd)"
OUT="$HERE/images"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$OUT"

if command -v magick >/dev/null 2>&1; then IM=(magick); else IM=(convert); fi

pdfimages -all -p "$PDF" "$TMP/img"

copie() {          # copie <source> <cible>
  cp "$TMP/$1" "$OUT/$2" && echo "  $2"
}
avec_masque() {    # avec_masque <image> <masque> <cible.png> : réapplique la transparence
  "${IM[@]}" "$TMP/$1" "$TMP/$2" -alpha off -compose CopyOpacity -composite "$OUT/$3" \
    && echo "  $3"
}

echo "Images écrites dans $OUT :"
copie       img-001-000.jpg                  couverture.jpg
avec_masque img-001-001.jpg img-001-002.jp2  logo.png
avec_masque img-002-003.jpg img-002-004.png  une-feuille.png
avec_masque img-002-007.jpg img-002-008.png  double-page.png
copie       img-003-009.jpg                  d66-fond.jpg
avec_masque img-003-010.jpg img-003-011.png  gildor.png
copie       img-004-016.png                  icone-agilite.png
copie       img-004-017.png                  icone-force.png
copie       img-004-018.png                  icone-esprit.png
copie       img-004-019.png                  icone-volonte.png
copie       img-009-023.jpg                  vehicules.jpg
copie       img-010-026.jpg                  papier.jpg
avec_masque img-012-036.jpg img-012-037.png  dandywine.png
copie       img-014-101.jpg                  dos.jpg
echo "Terminé. Compilez ensuite : lualatex element-fr.tex (deux fois)."
