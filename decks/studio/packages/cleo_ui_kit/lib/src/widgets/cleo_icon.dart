import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/cleo_icons.dart';

/// Renders a [CleoIconData] from the hand-drawn storybook icon set.
/// Mirrors the storybook's `<i data-icon data-size data-stroke>` API.
class CleoIcon extends StatelessWidget {
  const CleoIcon(
    this.icon, {
    super.key,
    this.size = 22,
    this.color,
    this.strokeWidth,
  });

  final CleoIconData icon;
  final double size;
  final Color? color;

  /// Overrides the icon's default 1.75 stroke width — used sparingly
  /// (e.g. a thinner stroke on the large member-card barcode).
  final double? strokeWidth;

  static final Map<String, Future<String>> _rawCache = {};

  Future<String> _loadWithStroke(BuildContext context) {
    final assetPath = 'packages/cleo_ui_kit/assets/icons/${icon.assetName}.svg';
    final raw = _rawCache[assetPath] ??= DefaultAssetBundle.of(context)
        .loadString(assetPath);
    return raw.then(
      (svg) => svg.replaceFirst(
        'stroke-width="1.75"',
        'stroke-width="$strokeWidth"',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final resolvedColor =
        color ?? IconTheme.of(context).color ?? const Color(0xFF000000);
    final colorFilter = ColorFilter.mode(resolvedColor, BlendMode.srcIn);

    if (strokeWidth == null) {
      return SvgPicture.asset(
        'packages/cleo_ui_kit/assets/icons/${icon.assetName}.svg',
        width: size,
        height: size,
        colorFilter: colorFilter,
      );
    }

    return SizedBox(
      width: size,
      height: size,
      child: FutureBuilder<String>(
        future: _loadWithStroke(context),
        builder: (context, snapshot) {
          final svg = snapshot.data;
          if (svg == null) return const SizedBox.shrink();
          return SvgPicture.string(
            svg,
            width: size,
            height: size,
            colorFilter: colorFilter,
          );
        },
      ),
    );
  }
}
