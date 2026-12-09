#!/usr/bin/env bash
# Build the CV from the Academic-CV-Template repo and copy it to data/.
#
#   tools/build_cv.sh [CV_REPO]
#
# CV_REPO defaults to $CV_REPO or ../Academic-CV-Template (a clone of
# git@github.com:sjauhri/Academic-CV-Template.git, which Overleaf syncs with).
# Uses tectonic (no pdflatex here). Tectonic cannot draw the "•" in Research
# Interests, so it builds a temp copy with \textbullet{}; the source stays as is.
# Writes page PNGs to $OUT/page_N.png so you can check for page gaps.
set -euo pipefail
site=$(cd "$(dirname "$0")/.." && pwd)
cv=${1:-${CV_REPO:-$site/../Academic-CV-Template}}
OUT=${OUT:-$(mktemp -d)}; mkdir -p "$OUT"
cd "$cv"
sed 's/•/\\textbullet{}/g' main_academic.tex > main_build.tex
trap 'rm -f "$cv/main_build.tex"' EXIT
tectonic -Z shell-escape --outdir "$OUT" main_build.tex 2>&1 | grep -i "error" || true
cp "$OUT/main_build.pdf" "$site/data/Academic_CV_SJ.pdf"
gs -q -dNOPAUSE -dBATCH -sDEVICE=png16m -r60 -sOutputFile="$OUT/page_%d.png" "$OUT/main_build.pdf"
echo "CV -> $site/data/Academic_CV_SJ.pdf ($(ls "$OUT"/page_*.png | wc -l) pages; previews in $OUT)"
