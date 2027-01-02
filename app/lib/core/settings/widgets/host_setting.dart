import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:mehwar/core/settings/models/backend_settings.dart';
import 'package:mehwar/core/settings/providers/settings_provider.dart';
import 'package:provider/provider.dart';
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
  bool _hasMadeFirstAttempt = false;

  @override
  void initState() {
    super.initState();

    final backendSettings = context.read<SettingsProvider>().backendSettings;

    _ipController.text = backendSettings.ipAddr ?? '';
    _portController.text = backendSettings.port?.toString() ?? '';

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
    final ip = _ipController.text;
    final port = _portController.text;

    final oldSettings = context.read<SettingsProvider>().backendSettings;

    final shouldEnable =
        (ip != oldSettings.ipAddr || int.tryParse(port) != oldSettings.port) &&
        ip.isNotEmpty &&
        port.isNotEmpty &&
        (!_hasMadeFirstAttempt ||
            (_validateIpAddr(ip) == null && _validatePort(port) == null));

    if (_isEnabledButton.value != shouldEnable) {
      _isEnabledButton.value = shouldEnable;
    }
  }

  String? _validateIpAddr(String ipAddr) {
    if (ipAddr.trim().isEmpty) {
      return "This field is required.";
    }

    final octets = ipAddr.trim().split('.');

    if (octets.length != 4) return "Invalid ip address.";

    for (final octet in octets) {
      final parsed = int.tryParse(octet);
      if (parsed == null || parsed < 0 || parsed > 255) {
        return "Invalid ip address.";
      }
    }

    return null;
  }

  String? _validatePort(String port) {
    if (port.trim().isEmpty) {
      return "This field is required.";
    }

    final actualPort = int.tryParse(port);
    return actualPort == null || actualPort < 1 || actualPort > 65535
        ? "Invalid port number."
        : null;
  }

  void _handleOnSaveChanges() {
    _hasMadeFirstAttempt = true;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final ipAddr = _ipController.text;
    final port = int.parse(_portController.text);

    final newSettings = BackendSettings(
      ipAddr: ipAddr,
      port: port,
    );

    context.read<SettingsProvider>().updateBackendSettings(newSettings);

    // update isEnabledButton...
    _listenUpdates();

    ShadToaster.of(context).show(
      const ShadToast(
        description: Text('Settings saved successfully!'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ShadForm(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _RowItem(
                  label: 'Host ip address',
                  child: ShadInputFormField(
                    controller: _ipController,
                    placeholder: const Text('127.0.0.1'),
                    validator: _validateIpAddr,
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
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 150,
                child: _RowItem(
                  label: 'Host port',
                  child: ShadInputFormField(
                    controller: _portController,
                    placeholder: const Text('8000'),
                    validator: _validatePort,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(5),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              _RowItem(
                label: '',
                child: ValueListenableBuilder(
                  valueListenable: _isEnabledButton,
                  builder: (_, isEnabled, _) {
                    return ShadButton(
                      onPressed: isEnabled ? _handleOnSaveChanges : null,
                      enabled: isEnabled,
                      child: const Text('Save changes'),
                    );
                  },
                ),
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

class _RowItem extends StatelessWidget {
  final String label;
  final Widget child;
  const _RowItem({
    required this.label,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}
