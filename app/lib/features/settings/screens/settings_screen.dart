import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:shad/shad.dart';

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
              ShadCard(
                title: const Text('Backend connection'),
                description: const Text(
                  'Configure the host running your Mehwar backend.',
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Host ip address'),
                              const SizedBox(height: 8),
                              ShadInput(
                                placeholder: const Text('127.0.0.1'),
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                      decimal: true,
                                    ),
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                    RegExp(r'[0-9.]'),
                                  ),
                                  LengthLimitingTextInputFormatter(15),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 110,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Host port'),
                              const SizedBox(height: 8),
                              ShadInput(
                                placeholder: const Text('8000'),
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(5),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        ShadButton(
                          onPressed: null,
                          child: const Text('Save changes'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Changes will apply when saved.',
                      style: textTheme.muted,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
