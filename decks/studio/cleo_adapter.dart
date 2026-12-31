import 'package:material_ui/material_ui.dart';
import 'package:studio_kit_api/studio_kit_api.dart';

import 'member.dart';

class CleoAdapter implements StudioKitAdapter, TokenCatalog, IconCatalog {
  @override
  String get kitId => 'cleo_membership';
  @override
  List<ComponentDescriptor> get components => [
    for (final (index, name) in ['Kartu', 'Hadiah', 'Riwayat'].indexed)
      ComponentDescriptor(
        name: 'Cleo$name',
        category: 'Cleo Membership',
        build: (_) => Member(initial: index),
        exportable: false,
      ),
  ];
  @override
  Widget scope(StudioVariant variant, Widget child) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: memberTheme(),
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
  List<String> get keys => ['reward'];
  @override
  Object? resolve(Object key, [String? path]) => path == null
      ? Icons.redeem
      : {'ink': ink, 'honey': honey, 'rust': rust}[path];
  @override
  Widget preview(String key, {required double size, required Color color}) =>
      Icon(Icons.redeem, size: size, color: color);
}
