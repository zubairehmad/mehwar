import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shad/shad.dart';

import 'hover_widget.dart';
import 'sidebar_item.dart';
import '../providers/navigation_provider.dart';
import '../../../core/widgets/shortcut_tooltip.dart';

class AppSidebar extends StatelessWidget {
  final bool isCollapsed;
  final void Function(bool)? onToggleCollapsed;

  const AppSidebar({
    super.key,
    this.isCollapsed = false,
    this.onToggleCollapsed,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = ShadTheme.of(context).textTheme;
    final navProvider = context.watch<NavigationProvider>();

    final selectedPage = navProvider.currentSelected;
    final onPageSelect = navProvider.selectPage;

    return ShadCard(
      gap: 0,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      radius: BorderRadius.zero,
      border: ShadBorder.none,
      footer: SidebarItem(
        icon: Icons.settings,
        tooltip: 'Settings',
        label: 'Settings',
        isSelected: selectedPage == AppPage.settings,
        isCollapsed: isCollapsed,
        onPressed: () => onPageSelect(AppPage.settings),
      ),
      child: Column(
        crossAxisAlignment: isCollapsed
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          if (isCollapsed)
            ShortcutTooltip(
              message: 'Expand sidebar',
              shortcut: ['Ctrl', 'B'],
              child: HoverWidget(
                whenHovering: IconButton(
                  onPressed: () => onToggleCollapsed?.call(false),
                  padding: EdgeInsets.zero,
                  icon: const Icon(Icons.chevron_right, size: 28),
                ),
                whenIdle: Text("M", style: textTheme.h4),
              ),
            )
          else
            _HeaderWidget(
              onCollapseSidebar: () => onToggleCollapsed?.call(true),
            ),
          const SizedBox(height: 16),
          SidebarItem(
            icon: Icons.memory,
            tooltip: 'Models',
            label: 'Models',
            isSelected: selectedPage == AppPage.models,
            isCollapsed: isCollapsed,
            onPressed: () => onPageSelect(AppPage.models),
          ),
        ],
      ),
    );
  }
}

class _HeaderWidget extends StatelessWidget {
  final VoidCallback onCollapseSidebar;
  const _HeaderWidget({required this.onCollapseSidebar});

  @override
  Widget build(BuildContext context) {
    final textTheme = ShadTheme.of(context).textTheme;

    return LayoutBuilder(
      builder: (_, constraints) {
        final canShowHeader = constraints.maxWidth >= 76;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                'Mehwar',
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.fade,
                style: textTheme.h4,
              ),
            ),
            if (canShowHeader)
              ShortcutTooltip(
                message: 'Collapse sidebar',
                shortcut: ['Ctrl', 'B'],
                child: IconButton(
                  onPressed: onCollapseSidebar,
                  padding: EdgeInsets.zero,
                  icon: const Icon(Icons.chevron_left, size: 28),
                ),
              ),
          ],
        );
      },
    );
  }
}
