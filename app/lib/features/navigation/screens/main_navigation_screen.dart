import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shad/shad.dart';

import '../widgets/app_sidebar.dart';
import '../../models/screens/models_screen.dart';
import '../../settings/screens/settings_screen.dart';

enum AppPage {
  models,
  settings,
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen>
    with SingleTickerProviderStateMixin {
  static const expandedWidth = 240.0;
  static const maxExpandedWidth = 360.0;
  static const minExpandedWidth = 180.0;
  static const collapsedWidth = 72.0;

  final _controller = ShadResizableController();
  final _groupKey = GlobalKey<ShadResizablePanelGroupState>();

  final _isSidebarCollapsed = ValueNotifier<bool>(false);
  bool _isProgrammaticResize = false;
  double _availableWidth = 0;
  late final AnimationController _snapAnimation;
  late Animation<double> _widthAnimation;

  AppPage _currentPage = AppPage.models;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onPanelResize);

    _snapAnimation = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _snapAnimation.addListener(_applyAnimatedWidth);
    _snapAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _isProgrammaticResize = false;
      }
    });
  }

  @override
  void dispose() {
    _controller.removeListener(_onPanelResize);
    _snapAnimation.dispose();
    _controller.dispose();
    _isSidebarCollapsed.dispose();
    super.dispose();
  }

  void _toggleCollapsed(bool shouldCollapse) {
    debugPrint('Called');
    if (shouldCollapse == _isSidebarCollapsed.value) return;
    if (_availableWidth <= 0 || _controller.panelsInfo.isEmpty) return;
    _isSidebarCollapsed.value = shouldCollapse;
    _resizeToAllowedWidth(_isSidebarCollapsed.value);
  }

  void _resizeToAllowedWidth(bool isCollapsedState) {
    if (_availableWidth <= 0 || _controller.panelsInfo.isEmpty) {
      return;
    }

    _groupKey.currentState?.onHandleDragEnd();

    _snapAnimation.stop();
    _isProgrammaticResize = true;

    final currentWidth = _controller.getPanelInfo(0).size * _availableWidth;
    final targetWidth = isCollapsedState ? collapsedWidth : expandedWidth;

    _widthAnimation =
        Tween<double>(
          begin: currentWidth,
          end: targetWidth,
        ).animate(
          CurvedAnimation(
            parent: _snapAnimation,
            curve: Curves.easeOutCubic,
          ),
        );

    _snapAnimation.forward(from: 0);
  }

  void _applyAnimatedWidth() {
    if (!_isProgrammaticResize || _availableWidth <= 0) return;

    final currentSize = _controller.getPanelInfo(0).size;
    final targetSize = _widthAnimation.value / _availableWidth;

    final layout = _controller.panelsInfo.map((p) => p.size).toList();

    _controller.resize(
      delta: targetSize - currentSize,
      initialLayout: layout,
      pivotIndices: [0, 1],
    );
  }

  void _onPanelResize() {
    if (_isProgrammaticResize ||
        _availableWidth <= 0 ||
        _controller.panelsInfo.isEmpty) {
      return;
    }

    final currentWidth = _controller.getPanelInfo(0).size * _availableWidth;
    if (!_isSidebarCollapsed.value && currentWidth < minExpandedWidth) {
      _resizeToAllowedWidth(false);
    }
    if (_isSidebarCollapsed.value && currentWidth > collapsedWidth + 12.0) {
      _resizeToAllowedWidth(true);
    }
  }

  void _onSelectPage(AppPage newPage) {
    if (_currentPage != newPage) {
      setState(() => _currentPage = newPage);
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
        builder: (ctx, constraints) {
          _availableWidth = constraints.maxWidth;

          final defaultSize = expandedWidth / _availableWidth;

          return ShadResizablePanelGroup(
            key: _groupKey,
            axis: Axis.horizontal,
            controller: _controller,
            children: [
              ShadResizablePanel(
                id: 'sidebar',
                defaultSize: defaultSize,
                minSize: collapsedWidth / _availableWidth,
                maxSize: maxExpandedWidth / _availableWidth,
                child: ValueListenableBuilder(
                  valueListenable: _isSidebarCollapsed,
                  builder: (_, isCollapsed, _) {
                    return AppSidebar(
                      isCollapsed: isCollapsed,
                      selectedPage: _currentPage,
                      onPageSelected: _onSelectPage,
                      onToggleCollapsed: _toggleCollapsed,
                    );
                  },
                ),
              ),
              ShadResizablePanel(
                id: 'main',
                defaultSize: 1.0 - defaultSize,
                child: IndexedStack(
                  index: _currentPage.index,
                  children: const [
                    ModelsScreen(),
                    SettingsScreen(),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
