#!/bin/bash
set -eu
cd "$(dirname "$0")"
root="$PWD"
studio=${STUDIO_ROOT:-../../../../Archipelago/ui_studio}
work=$(mktemp -d)
echo "Rendering with isolated Studio copy at $work"
rsync -a --exclude build --exclude .dart_tool "$studio/" "$work/"
python3 install.py "$work"
cd "$work/packages/studio_mcp_render"
flutter pub get --offline
for row in 'cleo cleo home card reward history account promo store inbox confirm success' 'bapenda sipabeta_palu s_home s_pay s_receipt'; do
 set -- $row
 if [[ ${1} != "${CLIENT:-$1}" ]]; then continue; fi
 out="$root/../../public/proposal/$1"
 doc="$work/designs/$2.flow.json"
 shift 2
 for screen in "$@"; do
 cat >"$work/request.json" <<JSON
{"doc":"$doc","screen":"$screen","frame":"android_medium","theme":"light","locale":"id","out":"$work/$screen.png"}
JSON
 STUDIO_RENDER_REQUEST="$work/request.json" flutter test --no-pub -r expanded test/render_test.dart
 magick "$work/$screen.png" -resize 840x -quality 94 "$out/$screen.webp"
 if [[ "$doc" == */cleo.flow.json ]]; then
   cp -f "$out/$screen.webp" "$root/../bapenda-kota-palu/public/assets/cleo/"
 fi
 done
done
