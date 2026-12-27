import 'package:material_ui/material_ui.dart';
import 'package:shad/shad.dart';

import 'core/theme/shad_app_theme.dart';
import 'features/navigation/screens/main_navigation_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ShadApp(
      theme: ShadAppTheme.lightTheme,
      darkTheme: ShadAppTheme.darkTheme,
      themeMode: ShadThemeMode.system,
      title: 'Mehwar',
      home: const MainNavigationScreen(),
    );
  }
}
