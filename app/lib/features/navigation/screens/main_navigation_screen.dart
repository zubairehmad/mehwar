import 'package:material_ui/material_ui.dart';
import 'package:shad/shad.dart';

import '../widgets/app_sidebar.dart';

class MainNavigationScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = ShadTheme.of(context).textTheme;

    return ShadResizablePanelGroup(
      axis: Axis.horizontal,
      showHandle: true,
      children: [
        ShadResizablePanel(
          id: 'sidebar',
          defaultSize: 0.20,
          minSize: 0.12,
          maxSize: 0.28,
          child: AppSidebar(),
        ),
        ShadResizablePanel(
          id: 'main',
          defaultSize: 0.80,
          child: Center(
            child: Text(
              'hello : )',
              style: textTheme.h1,
            ),
          ),
        ),
      ],
    );
  }
}
