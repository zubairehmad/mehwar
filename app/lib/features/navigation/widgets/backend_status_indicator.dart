import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shad/shad.dart';

import '../../../core/backend/providers/backend_provider.dart';

class BackendStatusIndicator extends StatelessWidget {
  final bool isCollapsed;
  const new({
    super.key,
    required this.isCollapsed,
  });

  @override
  Widget build(BuildContext context) {
    final status = context.select<BackendProvider, BackendConnectionStatus>(
      (p) => p.status,
    );

    late IconData icon;
    late String msg;
    late Color iconColor;

    switch (status) {
      case BackendConnectionStatus.connected:
        msg = 'Connected to backend.';
        icon = Icons.cloud_done;
        iconColor = Colors.green;
        break;
      case BackendConnectionStatus.connecting:
        msg = 'Connecting to backend...';
        icon = Icons.cloud_sync;
        iconColor = Colors.grey;
        break;
      case BackendConnectionStatus.disconnected:
        msg = 'Backend is not connected.';
        icon = Icons.cloud_off;
        iconColor = Colors.red;
    }

    return Tooltip(
      message: msg,
      child: Row(
        mainAxisAlignment: isCollapsed
            ? MainAxisAlignment.center
            : MainAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: iconColor,
            size: 26,
          ),
          if (!isCollapsed) ...[
            const SizedBox(width: 8),
            Text(
              "${status.name[0].toUpperCase()}${status.name.substring(1)}",
              style: ShadTheme.of(context).textTheme.list,
            ),
          ],
        ],
      ),
    );
  }
}
