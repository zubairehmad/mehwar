import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shad/shad.dart';

import 'core/theme/shad_app_theme.dart';
import 'core/settings/providers/settings_provider.dart';
import 'core/backend/providers/backend_provider.dart';
import 'features/navigation/screens/main_navigation_screen.dart';
import 'features/navigation/providers/navigation_provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
      ],
      child: ChangeNotifierProvider(
        create: (ctx) => BackendProvider(ctx.read<SettingsProvider>()),
        child: ShadApp(
          theme: ShadAppTheme.lightTheme,
          darkTheme: ShadAppTheme.darkTheme,
          themeMode: ShadThemeMode.system,
          title: 'Mehwar',
          home: const ShadToaster(
            child: MainNavigationScreen(),
          ),
        ),
      ),
    );
  }
}
