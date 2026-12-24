#!/bin/sh
# Refaz crates/gdl-ui/ui/icons/sprite.svg com os símbolos próprios (custom-symbols.svg) e os
# Material Symbols (Apache-2.0) que as telas usam. Para um ícone novo, acrescente o nome em
# SYMBOLS (ou em custom-symbols.svg) e rode de novo.
set -eu
SYMBOLS="cloud_off more_vert chevron_left chevron_right close search folder description table_chart slideshow list_alt draw drive_file_move picture_as_pdf image movie audio_file folder_zip draft offline_pin lock public domain link settings"
# Commit fixo: o sprite publicado não muda sem uma atualização explícita daqui.
MATERIAL_COMMIT=10ecc14790612ca8fd164e3f4ffe9c16fc50d5b7
BASE=https://raw.githubusercontent.com/google/material-design-icons/$MATERIAL_COMMIT/symbols/web
OUT="$(dirname "$0")/../crates/gdl-ui/ui/icons/sprite.svg"
CUSTOM="$(dirname "$0")/../crates/gdl-ui/ui/icons/custom-symbols.svg"
{
  printf '<svg xmlns="http://www.w3.org/2000/svg">\n'
  cat "$CUSTOM"
  for name in $SYMBOLS; do
    svg=$(curl -sSfL "$BASE/$name/materialsymbolsoutlined/${name}_24px.svg")
    viewbox=$(printf '%s' "$svg" | sed -n 's/.*viewBox="\([^"]*\)".*/\1/p')
    paths=$(printf '%s' "$svg" | sed 's/^<svg[^>]*>//; s/<\/svg>$//')
    printf '  <symbol id="%s" viewBox="%s">%s</symbol>\n' "$name" "$viewbox" "$paths"
  done
  printf '</svg>\n'
} > "$OUT.tmp"
mv "$OUT.tmp" "$OUT"
