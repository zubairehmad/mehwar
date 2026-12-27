import 'package:material_ui/material_ui.dart';
import 'package:shad/shad.dart';

class SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final bool isCollapsed;
  final String tooltip;
  final bool showTooptipOnlyOnCollapsed;
  final VoidCallback onPressed;

  const SidebarItem({
    super.key,
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.isCollapsed,
    required this.onPressed,
    this.tooltip = '',
    this.showTooptipOnlyOnCollapsed = true,
  });

  @override
  Widget build(BuildContext context) => Tooltip(
    message: isCollapsed
        ? tooltip
        : showTooptipOnlyOnCollapsed
        ? ''
        : tooltip,
    child: ShadButton.ghost(
      height: 44,
      width: double.infinity,
      mainAxisAlignment: isCollapsed
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      padding: EdgeInsets.zero,
      backgroundColor: isSelected
          ? ShadTheme.of(context).colorScheme.secondary
          : Colors.transparent,
      foregroundColor: isSelected
          ? ShadTheme.of(context).colorScheme.secondaryForeground
          : ShadTheme.of(context).colorScheme.foreground,
      leading: Icon(icon, size: 28),
      expands: true,
      onPressed: onPressed,
      child: isCollapsed
          ? null
          : Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.fade,
              textAlign: TextAlign.start,
              style: ShadTheme.of(context).textTheme.list,
            ),
    ),
  );
}
