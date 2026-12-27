import 'package:flutter/widgets.dart';
import 'package:shad/shad.dart';

import '../widgets/host_setting.dart';

enum AppThemePreference {
  system('System'),
  light('Light'),
  dark('Dark');

  final String label;
  const AppThemePreference(this.label);
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = ShadTheme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Settings', style: textTheme.h1),
              const SizedBox(height: 8),
              Text(
                'Manage your application preferences.',
                style: textTheme.muted,
              ),
              const SizedBox(height: 32),
              ShadCard(
                title: const Text('Appearance'),
                description: const Text(
                  'Customize how Mehwar looks on your device.',
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('App theme'),
                    SizedBox(
                      width: 180,
                      child: ShadSelect<AppThemePreference>(
                        initialValue: AppThemePreference.system,
                        selectedOptionBuilder: (_, v) => Text(v.label),
                        options: AppThemePreference.values
                            .map(
                              (v) => ShadOption(
                                value: v,
                                child: Text(v.label),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const ShadCard(
                title: Text('Backend connection'),
                description: Text(
                  'Configure the host running your Mehwar backend.',
                ),
                child: HostSetting(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
