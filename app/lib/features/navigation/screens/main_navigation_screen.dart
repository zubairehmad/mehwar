import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shad/shad.dart';

import '../widgets/app_sidebar.dart';
import '../providers/navigation_provider.dart';
import '../../../core/settings/screens/settings_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  static const minSizeThreshold = 0.15;
  static const _collapsedWidth = 58;

  /// tolerance for equality checks between floating point numbers
  static const _floatingPointTolerance = 0.00001;

  final _controller = ShadResizableController();
  final _isSidebarCollapsed = ValueNotifier<bool>(false);

  double _availableWidth = -1;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onPanelResize);
  }

  @override
  void dispose() {
    _controller.removeListener(_onPanelResize);
    _controller.dispose();
    _isSidebarCollapsed.dispose();
    super.dispose();
  }

  void _toggleCollapsed(bool shouldCollapse) {
    if (shouldCollapse == _isSidebarCollapsed.value ||
        _controller.panelsInfo.isEmpty ||
        _availableWidth == -1) {
      return;
    }

    _isSidebarCollapsed.value = shouldCollapse;

    final sidebarPanel = _controller.panelsInfo[0];

    // directly update values to avoid calling their shitty api
    if (!shouldCollapse) {
      _controller.panelsInfo[0] = ShadPanelInfo(
        id: sidebarPanel.id,
        defaultSize: 0.25,
        minSize: minSizeThreshold,
        maxSize: 0.35,
      )..size = 0.25;
    } else {
      final minSize = _collapsedWidth / _availableWidth;

      _controller.panelsInfo[0] = ShadPanelInfo(
        id: sidebarPanel.id,
        defaultSize: minSize,
        minSize: minSize,
        maxSize: minSize,
      )..size = minSize;
    }
  }

  void _onPanelResize() {
    if (_controller.panelsInfo.isEmpty) return;
    final currSize = _controller.getPanelInfo(0).size;
    final nextSize = _controller.getPanelInfo(1).size;

    if (!_isSidebarCollapsed.value && currSize < minSizeThreshold) {
      // dont let sidebar get smaller than minSizeThreshold on expanded state
      _controller.resize(
        delta: minSizeThreshold - currSize,
        initialLayout: [currSize, nextSize],
        pivotIndices: [0, 1],
      );
    }
  }

  void _clampCollapsedSidebar(double availableWidth) {
    if (_controller.panelsInfo.isEmpty || !_isSidebarCollapsed.value) return;

    final sidebarPanel = _controller.getPanelInfo(0);
    final allowedSize = _collapsedWidth / availableWidth;

    if ((sidebarPanel.size - allowedSize).abs() > _floatingPointTolerance) {
      _controller.panelsInfo[0] = ShadPanelInfo(
        id: sidebarPanel.id,
        defaultSize: allowedSize,
        minSize: allowedSize,
        maxSize: allowedSize,
      )..size = allowedSize;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      autofocus: true,
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.keyB &&
            HardwareKeyboard.instance.isControlPressed) {
          _toggleCollapsed(!_isSidebarCollapsed.value);
          return KeyEventResult.handled;
        }

        return KeyEventResult.ignored;
      },
      child: LayoutBuilder(
        builder: (_, constraints) {
          // window width changed
          if (_availableWidth != constraints.maxWidth) {
            _clampCollapsedSidebar(constraints.maxWidth);
          }

          _availableWidth = constraints.maxWidth;
          final minSize = _collapsedWidth / _availableWidth;

          return ValueListenableBuilder(
            valueListenable: _isSidebarCollapsed,
            builder: (_, isCollapsed, child) {
              final defaultSize = isCollapsed ? minSize : 0.25;

              return ShadResizablePanelGroup(
                axis: Axis.horizontal,
                controller: _controller,
                showHandle: !isCollapsed,
                children: [
                  ShadResizablePanel(
                    id: 'sidebar',
                    defaultSize: defaultSize,
                    minSize: minSize,
                    maxSize: isCollapsed ? minSize : 0.35,
                    child: AppSidebar(
                      isCollapsed: isCollapsed,
                      onToggleCollapsed: _toggleCollapsed,
                    ),
                  ),
                  ShadResizablePanel(
                    id: 'main',
                    defaultSize: 1 - defaultSize,
                    child: Selector<NavigationProvider, int>(
                      selector: (_, p) => p.currentSelected.index,
                      builder: (_, idx, _) => IndexedStack(
                        index: idx,
                        children: const [
                          SizedBox.expand(
                            child: SettingsScreen(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
