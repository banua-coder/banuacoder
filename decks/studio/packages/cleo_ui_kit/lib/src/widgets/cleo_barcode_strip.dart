import 'package:barcode_widget/barcode_widget.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/cleo_colors.dart';
import '../theme/cleo_tokens.dart';

enum CleoBarcodeMode { code128, qr }

/// The scannable code strip shown below the foil card — matches
/// `.barcode-strip`. Renders a real, cashier-scannable [BarcodeWidget] from
/// local state only; per PRD G3 this must never wait on a network fetch.
///
/// Below the image, mirrors native `DialogDetailKartu`'s single "Kode
/// Member / No HP Anda" label followed by the stacked kode/phone values.
/// Unlike native, switching [mode] cross-fades the barcode/QR image via
/// [AnimatedSwitcher]; the phone/code text stays put since it doesn't
/// depend on [mode]. The barcode (wide, short) and QR (square) frames are
/// very different sizes, so the crossfade is wrapped in an
/// [AnimatedContainer] that animates the frame's height to match — without
/// it, the outgoing/incoming frames would visibly overlap mid-transition
/// and the container would snap to the new size instead of resizing.
class CleoBarcodeStrip extends StatelessWidget {
  final String code;
  final CleoBarcodeMode mode;
  final String? phone;
  final String? memberCode;

  const CleoBarcodeStrip({
    super.key,
    required this.code,
    this.mode = CleoBarcodeMode.code128,
    this.phone,
    this.memberCode,
  });

  /// [_ScanFrame]'s 14px padding on each side plus the barcode/QR image's
  /// own height, matching the values passed to [BarcodeWidget] below.
  static const double _barcodeFrameHeight = 90 + 28;
  static const double _qrFrameHeight = 180 + 28;

  /// Matches native: `telpon != null ? telpon.replace("+62", "0") : "-"`.
  static String _formatPhone(String? phone) {
    if (phone == null || phone.isEmpty) return '-';
    return phone.replaceAll('+62', '0');
  }

  /// Falls back to the scannable [code] (e.g. barcode payload) if no
  /// distinct member code was supplied, so this row is never blank when a
  /// code is already on screen.
  String _resolveMemberCode() {
    if (memberCode != null && memberCode!.isNotEmpty) return memberCode!;
    return code.isNotEmpty ? code : '-';
  }

  @override
  Widget build(BuildContext context) {
    final tokens =
        Theme.of(context).extension<CleoTokens>() ?? CleoTokens.light();
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        gradient: tokens.foilGradient,
        borderRadius: BorderRadius.circular(tokens.radiusMd + 3),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(tokens.radiusMd),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: tokens.durBase,
              curve: tokens.easeOut,
              height: switch (mode) {
                CleoBarcodeMode.code128 => _barcodeFrameHeight,
                CleoBarcodeMode.qr => _qrFrameHeight,
              },
              alignment: Alignment.center,
              clipBehavior: Clip.hardEdge,
              decoration: const BoxDecoration(),
              child: AnimatedSwitcher(
                duration: tokens.durBase,
                switchInCurve: tokens.easeOut,
                switchOutCurve: tokens.easeOut,
                // The default transitionBuilder fades both the outgoing and
                // incoming child in parallel across the whole duration, so
                // they're both partially visible at once — fine for
                // same-shaped content, but the wide barcode and square QR
                // visibly clash when overlaid mid-crossfade. Splitting the
                // fade into sequential halves (out then in, keyed off
                // whether this animation is running forward or in reverse)
                // means only one is ever significantly visible.
                transitionBuilder: (child, animation) {
                  final isOutgoing =
                      animation.status == AnimationStatus.reverse;
                  final opacity = CurvedAnimation(
                    parent: animation,
                    curve: isOutgoing
                        ? const Interval(0.0, 0.5)
                        : const Interval(0.5, 1.0),
                  );
                  return FadeTransition(opacity: opacity, child: child);
                },
                child: _ScanFrame(
                  key: ValueKey(mode),
                  color: tokens.foilGold500,
                  child: switch (mode) {
                    CleoBarcodeMode.code128 => BarcodeWidget(
                      barcode: Barcode.code128(),
                      data: code,
                      color: CleoColors.ink900,
                      drawText: false,
                      width: double.infinity,
                      height: 90,
                    ),
                    CleoBarcodeMode.qr => BarcodeWidget(
                      barcode: Barcode.qrCode(),
                      data: code,
                      color: CleoColors.ink900,
                      width: 180,
                      height: 180,
                    ),
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              phone == null ? 'Kode member' : 'Kode member / No. HP',
              textAlign: TextAlign.center,
              style: textTheme.bodySmall?.copyWith(color: CleoColors.textMuted),
            ),
            const SizedBox(height: 8),
            Text(
              _resolveMemberCode(),
              textAlign: TextAlign.center,
              style: textTheme.displaySmall?.copyWith(color: CleoColors.ink800),
            ),
            const SizedBox(height: 2),
            if (phone != null)
              Text(
                _formatPhone(phone),
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall?.copyWith(
                  color: CleoColors.rust400,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Viewfinder-style corner brackets framing the code — matches the foil
/// card's gold accent instead of a bare code on white.
class _ScanFrame extends StatelessWidget {
  const _ScanFrame({super.key, required this.child, required this.color});

  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Padding(padding: const EdgeInsets.all(14), child: child),
        Positioned(
          top: 0,
          left: 0,
          child: _CornerBracket(alignment: Alignment.topLeft, color: color),
        ),
        Positioned(
          top: 0,
          right: 0,
          child: _CornerBracket(alignment: Alignment.topRight, color: color),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          child: _CornerBracket(alignment: Alignment.bottomLeft, color: color),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: _CornerBracket(alignment: Alignment.bottomRight, color: color),
        ),
      ],
    );
  }
}

class _CornerBracket extends StatelessWidget {
  const _CornerBracket({required this.alignment, required this.color});

  final Alignment alignment;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final isTop = alignment.y < 0;
    final isLeft = alignment.x < 0;
    const side = BorderSide(color: Colors.transparent, width: 3);

    return SizedBox(
      width: 22,
      height: 22,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            top: isTop ? side.copyWith(color: color) : side,
            bottom: !isTop ? side.copyWith(color: color) : side,
            left: isLeft ? side.copyWith(color: color) : side,
            right: !isLeft ? side.copyWith(color: color) : side,
          ),
        ),
      ),
    );
  }
}
