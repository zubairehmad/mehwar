import 'package:material_ui/material_ui.dart';
import 'package:window_manager/window_manager.dart';
import 'package:provider/provider.dart';
import 'package:shad/shad.dart';

import 'core/theme/shad_app_theme.dart';
import 'features/navigation/screens/main_navigation_screen.dart';
import 'features/navigation/providers/navigation_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final window = WindowManager.instance.getCurrent()!;

  window.minimumSize = const Size(900, 600).toNative();
  window.setSize(const Size(1200, 800).toNative(), false);

  window.center();
  window.show();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => NavigationProvider(),
      child: ShadApp(
        theme: ShadAppTheme.lightTheme,
        darkTheme: ShadAppTheme.darkTheme,
        themeMode: ShadThemeMode.system,
        title: 'Mehwar',
        home: const MainNavigationScreen(),
      ),
    );
  }
}
