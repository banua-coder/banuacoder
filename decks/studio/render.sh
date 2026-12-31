#!/bin/bash
set -eu
cd "$(dirname "$0")"
root="$PWD"
studio=${STUDIO_ROOT:-../../../../Archipelago/ui_studio}
work=$(mktemp -d)
echo "Rendering with isolated Studio copy at $work"
rsync -a --exclude build --exclude .dart_tool "$studio/" "$work/"
cd "$work/packages/studio_mcp_render"
cp -f "$root"/{cleo_adapter.dart,../cleo_demo/lib/member.dart} test/
cp -f "$root"/../cleo_demo/mascot.png .
echo '  assets: [mascot.png]' >> pubspec.yaml
flutter pub get --offline
cp -f "$root/cleo.flow.json" "$work/designs/cleo.flow.json"
sed -i '' "1i\\
import 'cleo_adapter.dart';
s/adapter: SipabetaKitAdapter(),/adapter: doc.id == 'flow_cleo' ? CleoAdapter() : SipabetaKitAdapter(),/" test/support.dart
sed -i '' '/await t.pumpWidget(previewApp/a\
    if (screen.id == "card") { await t.runAsync(() async { await precacheImage(const AssetImage("mascot.png"), t.element(find.byType(Image).first)); }); }
' test/render_test.dart
for row in 'cleo cleo card reward history' 'bapenda sipabeta_palu s_home s_pay s_receipt'; do
 set -- $row
 out="$root/../../public/proposal/$1"
 doc="$work/designs/$2.flow.json"
 shift 2
 for screen in "$@"; do
 cat >"$work/request.json" <<JSON
{"doc":"$doc","screen":"$screen","frame":"android_medium","theme":"light","locale":"id","out":"$work/$screen.png"}
JSON
 STUDIO_RENDER_REQUEST="$work/request.json" flutter test --no-pub -r expanded test/render_test.dart
 magick "$work/$screen.png" -resize 840x -quality 94 "$out/$screen.webp"
 done
done
