import 'package:flutter/widgets.dart';
import 'package:shad/shad.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = ShadTheme.of(context).textTheme;
    return Center(
      child: Text(
        'hello : )',
        style: textTheme.h1,
      ),
    );
  }
}
