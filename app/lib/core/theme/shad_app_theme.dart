import 'package:flutter/widgets.dart';
import 'package:shad/shad.dart';

class ShadAppTheme {
  const ShadAppTheme._();

  static final lightTheme = ShadThemeData(
    brightness: Brightness.light,
    colorScheme: const ShadZincColorScheme.light(),
    style: ShadStyleTokens.nova,
  );

  static final darkTheme = ShadThemeData(
    brightness: Brightness.dark,
    colorScheme: const ShadZincColorScheme.dark(),
    style: ShadStyleTokens.nova,
  );
}
