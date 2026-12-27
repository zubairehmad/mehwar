import 'package:material_ui/material_ui.dart';

class ShortcutTooltip extends StatelessWidget {
  final String message;
  final List<String> shortcut;
  final Widget child;

  const ShortcutTooltip({
    super.key,
    required this.message,
    required this.shortcut,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      richMessage: WidgetSpan(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message),
            const SizedBox(width: 12),
            ...List.generate((shortcut.length << 1) - 1, (i) {
              if (i.isOdd) {
                return const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3),
                  child: Text('+'),
                );
              }

              final text = shortcut[i >> 1];

              return DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.8),
                  borderRadius: const BorderRadius.all(Radius.circular(4)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 2,
                  ),
                  child: Text(text),
                ),
              );
            }),
          ],
        ),
      ),
      child: child,
    );
  }
}
