"""Install the Cleo kit alongside Sipabeta in standalone Archipelago Studio."""
from pathlib import Path
import shutil
import sys

src = Path(__file__).resolve().parent
root = Path(sys.argv[1]).resolve()
render = root / 'packages/studio_mcp_render'
assert (root / 'packages/sipabeta_ui_kit').is_dir()


def patch(path, old, new):
    data = path.read_text()
    if new in data:
        return
    if data.count(old) != 1:
        raise ValueError(f'Unexpected Studio layout in {path}')
    path.write_text(data.replace(old, new))


for package in ('cleo_ui_kit', 'cleo_ui_kit_studio'):
    target = root / 'packages' / package
    if target.exists() and not (target / '.installed_by_banuacoder').exists():
        raise FileExistsError(target)
    shutil.copytree(src / 'packages' / package, target, dirs_exist_ok=True,
                    ignore=shutil.ignore_patterns('build','.dart_tool','pubspec.lock'))
    (target / '.installed_by_banuacoder').touch()
patch(root/'packages/cleo_ui_kit/pubspec.yaml','publish_to: none','publish_to: none\nresolution: workspace')
patch(root/'pubspec.yaml','  - packages/sipabeta_ui_kit_studio',
      '  - packages/sipabeta_ui_kit_studio\n  - packages/cleo_ui_kit\n  - packages/cleo_ui_kit_studio')
for folder in ('designs','app/assets'):
    shutil.copyfile(src/'cleo.flow.json',root/folder/'cleo.flow.json')
for folder,prefix in [(root/'app','../packages/'),(render,'../')]:
    anchor = f'    path: {prefix}sipabeta_ui_kit_studio'
    patch(folder/'pubspec.yaml',anchor,anchor+f'\n  cleo_ui_kit_studio:\n    path: {prefix}cleo_ui_kit_studio')
patch(root/'app/pubspec.yaml','    - assets/sipabeta_palu.flow.json',
      '    - assets/sipabeta_palu.flow.json\n    - assets/cleo.flow.json')
main = (root/'app/lib/main.dart').read_text()
(root/'app/lib/main_cleo.dart').write_text(main.replace('sipabeta_ui_kit_studio','cleo_ui_kit_studio')
    .replace('sipabeta_palu.flow','cleo.flow').replace('SipabetaKitAdapter()', 'CleoAdapter()'))
support = render/'test/support.dart'
patch(support,"import 'dart:io';","import 'dart:io';\nimport 'package:cleo_ui_kit_studio/cleo_ui_kit_studio.dart';")
patch(support,'adapter: SipabetaKitAdapter(),',"adapter: doc.id == 'flow_cleo' ? CleoAdapter() : SipabetaKitAdapter(),")
patch(support,'Future<void> loadStudioFonts() async {',"""Future<void> loadStudioFonts() async {
  for(final family in ['Fraunces','Plus Jakarta Sans']){
    final loader=FontLoader('packages/cleo_ui_kit/$family');
    for(final file in Directory('../cleo_ui_kit/assets/fonts').listSync().whereType<File>()){
      if(file.path.contains(family.replaceAll(' ',''))){
        loader.addFont(Future.value(ByteData.sublistView(file.readAsBytesSync())));
      }
    }
    await loader.load();
  }""")
anchor='await t.pumpWidget(previewApp(doc, spec, session, boundary));'
patch(render/'test/render_test.dart',anchor,anchor+"""
    if (doc.id == 'flow_cleo') {
      await t.runAsync(() async {
        await Future<void>.delayed(const Duration(milliseconds: 220));
      });
      await t.pump();
    }""")
