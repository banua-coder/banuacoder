import 'package:material_ui/material_ui.dart';
import 'package:studio_kit_api/studio_kit_api.dart';

import 'package:cleo_ui_kit/cleo_ui_kit.dart';

class CleoAdapter implements StudioKitAdapter, TokenCatalog, IconCatalog {
  @override
  String get kitId => 'cleo_membership';
  @override
  List<ComponentDescriptor> get components => [
    for (final page in CleoPage.values)
      ComponentDescriptor(
        name: 'Cleo${page.name[0].toUpperCase()}${page.name.substring(1)}',
        category: 'Cleo Membership',
        build: (_) => CleoMember(initial: page, key: ValueKey(page)),
        exportable: false,
      ),
  ];
  @override
  Widget scope(StudioVariant variant, Widget child) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: CleoTheme.light(),
    home: child,
  );
  @override
  Widget sheet(
    StudioVariant variant, {
    required Animation<double> progress,
    required Widget child,
    required VoidCallback onClose,
    String? title,
  }) => scope(variant, Material(child: child));
  @override
  TokenCatalog get tokens => this;
  @override
  IconCatalog get icons => this;
  @override
  List<String> paths(TokenKind kind) =>
      kind == TokenKind.color ? ['ink', 'honey', 'rust'] : [];
  @override
  List<String> get keys => ['gift', 'barcode', 'history'];
  @override
  Object? resolve(Object key, [String? path]) => path == null
      ? {
          'gift': CleoIcons.gift,
          'barcode': CleoIcons.barcode,
          'history': CleoIcons.history,
        }[key]
      : {
          'ink': CleoColors.ink800,
          'honey': CleoColors.honey200,
          'rust': rust,
        }[path];
  @override
  Widget preview(String key, {required double size, required Color color}) =>
      CleoIcon(resolve(key) as CleoIconData, size: size, color: color);
}
