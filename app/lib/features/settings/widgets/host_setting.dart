import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:shad/shad.dart';

class HostSetting extends StatefulWidget {
  const new({super.key});

  @override
  State<HostSetting> createState() => _HostSettingState();
}

class _HostSettingState extends State<HostSetting> {
  final _formKey = GlobalKey<ShadFormState>();

  final _ipController = TextEditingController();
  final _portController = TextEditingController();
  final _isEnabledButton = ValueNotifier(false);

  @override
  void initState() {
    super.initState();

    _ipController.addListener(_listenUpdates);
    _portController.addListener(_listenUpdates);
  }

  @override
  void dispose() {
    _ipController.removeListener(_listenUpdates);
    _portController.removeListener(_listenUpdates);
    _ipController.dispose();
    _portController.dispose();

    super.dispose();
  }

  void _listenUpdates() {
    final shouldEnable =
        _ipController.text.isNotEmpty && _portController.text.isNotEmpty;

    if (_isEnabledButton.value != shouldEnable) {
      _isEnabledButton.value = shouldEnable;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ShadForm(
      key: _formKey,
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
                      controller: _ipController,
                      placeholder: const Text('127.0.0.1'),
                      keyboardType: const TextInputType.numberWithOptions(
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
                      controller: _portController,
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
              ValueListenableBuilder(
                valueListenable: _isEnabledButton,
                builder: (_, isEnabled, _) {
                  return ShadButton(
                    onPressed: isEnabled ? () {} : null,
                    enabled: isEnabled,
                    child: const Text('Save changes'),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '* Changes will apply when saved.',
            style: ShadTheme.of(context).textTheme.muted,
          ),
        ],
      ),
    );
  }
}
