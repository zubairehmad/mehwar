import 'package:material_ui/material_ui.dart';
import 'package:window_manager/window_manager.dart';

import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final window = WindowManager.instance.getCurrent()!;

  window.minimumSize = const Size(900, 600).toNative();
  window.setSize(const Size(1200, 800).toNative(), false);

  window.center();
  window.show();

  runApp(const MyApp());
}
