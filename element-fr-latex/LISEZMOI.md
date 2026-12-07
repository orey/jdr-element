# ELEMENT — Édition gratuite (VF) — sources LaTeX

Mise en page inspirée d'*ELEMENT Free Edition* v1.3 (Gildor Games, CC BY 4.0) :
format Letter, deux colonnes, une couleur par section (bleu pour les règles des joueurs,
rouille pour le MJ et la magie, brun pour l'équipement, gris pour les monstres et les conversions).

## Contenu

| Fichier | Rôle |
| --- | --- |
| `element-fr.tex` | Le texte, une section par page comme l'original |
| `element-fr.sty` | La mise en page : polices, couleurs, titres, tableaux, feuille de personnage |
| `extraire-images.sh` | Extrait les illustrations de votre PDF original vers `images/` |

## Compiler

```sh
./extraire-images.sh /chemin/vers/2025_ELEMENT_-_Free_Edition.pdf   # une seule fois
xelatex element-fr.tex && xelatex element-fr.tex                     # ou lualatex
```

Deux passes sont nécessaires pour les numéros de page (sommaire, « voir page… »).
Sans les images, un cadre pointillé marque leur emplacement : le document compile quand même.

Paquets requis (Debian/Ubuntu) : `texlive-xetex` (ou `texlive-luatex`), `texlive-latex-extra`,
`texlive-pictures`, `texlive-lang-french`, `poppler-utils`, `imagemagick`.

## Polices

Le style essaie, dans l'ordre : **Libre Franklin** (la plus proche du Franklin Gothic de l'original),
**Fira Sans**, puis **TeX Gyre Heros** (toujours présente avec TeX Live).
Pour changer, modifiez le bloc « Polices » de `element-fr.sty`.

## Personnaliser

- Couleur d'une section : premier argument de `\elpage{elbleu}{Titre}{…}`
  (`elbleu`, `elrouille`, `elbrun`, `elgris`, ou toute couleur xcolor).
- Mots-clés en couleur : `\mot{…}` ; exemples : `\exemple{…}`.
- Image : `\elimage[largeur]{nom}` cherche `images/nom.png` puis `images/nom.jpg`.
- Taille du texte : `Scale=0.86` dans `element-fr.sty`. Les règles de base et les règles du MJ
  tiennent sur deux pages chacune avec le texte actuel ; vers `Scale=0.8`, elles se rapprochent d'une page.
