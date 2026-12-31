import 'package:material_ui/material_ui.dart';

import '../theme/cleo_colors.dart';
import '../theme/cleo_icons.dart';
import '../theme/cleo_tokens.dart';
import 'cleo_icon.dart';

class CleoBottomNavItem {
  final CleoIconData icon;
  final String label;

  const CleoBottomNavItem({required this.icon, required this.label});
}

/// The 4-item bottom tab bar — matches `.bottom-nav` / `.bottom-nav-item`.
class CleoBottomNav extends StatelessWidget {
  final List<CleoBottomNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CleoBottomNav({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: CleoColors.bgElevated,
        border: const Border(top: BorderSide(color: CleoColors.borderSoft)),
        boxShadow: [
          BoxShadow(
            color: CleoColors.ink900.withValues(alpha: 0.06),
            offset: const Offset(0, -8),
            blurRadius: 24,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: 8,
          right: 8,
          top: 10,
          bottom: 10 + bottomInset,
        ),
        child: Row(
          children: [
            for (var i = 0; i < items.length; i++)
              Expanded(
                child: _NavItem(
                  items[i],
                  active: i == currentIndex,
                  onTap: () => onTap(i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final CleoBottomNavItem item;
  final bool active;
  final VoidCallback onTap;

  const _NavItem(this.item, {required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final tokens =
        Theme.of(context).extension<CleoTokens>() ?? CleoTokens.light();
    final color = active ? CleoColors.rust500 : CleoColors.textFaint;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(tokens.radiusSm),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: tokens.durFast,
              curve: tokens.easeOut,
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: active ? CleoColors.honey200 : Colors.transparent,
                borderRadius: BorderRadius.circular(tokens.radiusPill),
              ),
              alignment: Alignment.center,
              child: ExcludeSemantics(
                child: CleoIcon(item.icon, size: 18, color: color),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              item.label,
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
