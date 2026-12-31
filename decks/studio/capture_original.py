"""Render real app screens with its existing widget-test fakes, outside the working tree."""
from pathlib import Path
import shutil,subprocess,tempfile,sys
source=Path(sys.argv[1]).resolve()
out=Path(__file__).resolve().parents[1]/'bapenda-kota-palu/public/assets/cleo'
with tempfile.TemporaryDirectory() as work:
 root=Path(work)
 for name in ['lib','test','assets']:
  shutil.copytree(source/name,root/name)
 for name in ['pubspec.yaml','pubspec.lock','l10n.yaml']:
  shutil.copy(source/name,root)
 subprocess.run(['flutter','pub','get','--offline'],cwd=root,check=True)
 for name,body in {
 'home':"""await sessionStore.saveSession('member-token', _member);
 await authCubit.signedIn('member-token', _member);
 await tester.pumpWidget(buildHome());""",
 'membership_card':"""final store = await seedSession();
 await tester.pumpWidget(MaterialApp(home: MembershipCardScreen(sessionStore:store)));""",
 'points':"""await tester.pumpWidget(buildPoints(_FakePointsRepository([_itemA])));""",
 }.items():
  path=root/f'test/features/{name}/presentation/screens/{name}_screen_test.dart'
  code=path.read_text().replace('Jane Doe','Rani Putri').replace("'+6281234567890'","'080000000000'").replace('4001223188900','DEMO0024').replace('saldoPoin: 250','saldoPoin: 1240').replace('saldoPoin: 2450','saldoPoin: 1240').replace('nilaiPoin: 50000','nilaiPoin: 10000')
  code=code[:code.index('  testWidgets(')]+"""
  testWidgets('reference', (tester) async {
    tester.view.physicalSize=const Size(824,1830);
    tester.view.devicePixelRatio=2;
    addTearDown(tester.view.reset);
    await tester.runAsync(()async{
      for(final family in ['Fraunces','Plus Jakarta Sans']){
        final loader=FontLoader(family);
        for(final file in Directory('assets/fonts').listSync().where((f)=>f.path.contains(family.replaceAll(' ','')))){
          loader.addFont(Future.value(ByteData.sublistView(File(file.path).readAsBytesSync())));
        }
        await loader.load();
      }
    });
    final captureKey=GlobalKey();
    BODY
    await _settle(tester);
    await tester.runAsync(()async{await Future<void>.delayed(const Duration(milliseconds:250));});
    await _settle(tester);
    await tester.runAsync(()async{
      final boundary=captureKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final image=await boundary.toImage(pixelRatio:2);
      final bytes=await image.toByteData(format:ui.ImageByteFormat.png);
      File('before.png').writeAsBytesSync(bytes!.buffer.asUint8List());
    });
  });
}
""".replace('BODY',body.replace('await tester.pumpWidget(', 'await tester.pumpWidget(RepaintBoundary(key:captureKey,child:')[:-2]+'));')
  code=code.replace('MaterialApp(', 'MaterialApp(debugShowCheckedModeBanner:false,theme:CleoTheme.light(),').replace('MaterialApp.router(', 'MaterialApp.router(debugShowCheckedModeBanner:false,theme:CleoTheme.light(),')
  path.write_text("""import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/services.dart';
import 'package:flutter/rendering.dart';
import 'package:cleo_membership/packages/app_ui_kit/app_ui_kit.dart';
"""+code)
  subprocess.run(['flutter','test','--no-pub','-r','expanded',str(path)],cwd=root,check=True)
  subprocess.run(['magick',str(root/'before.png'),'-quality','94',str(out/f'before-{name}.webp')],check=True)
