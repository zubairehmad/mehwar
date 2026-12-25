import 'package:material_ui/material_ui.dart';
import 'package:shad/shad.dart';

class AppSidebar extends StatelessWidget {
  const AppSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return ShadCard(
      gap: 0,
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      radius: BorderRadius.zero,
      border: ShadBorder.none,
      child: const Column(),
    );
  }
}
