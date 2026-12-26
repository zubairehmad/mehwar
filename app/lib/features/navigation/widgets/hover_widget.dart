import 'package:flutter/widgets.dart';

class HoverWidget extends StatefulWidget {
  final Widget whenHovering;
  final Widget whenIdle;

  const HoverWidget({
    super.key,
    required this.whenHovering,
    required this.whenIdle,
  });

  @override
  State<HoverWidget> createState() => _HoverWidgetState();
}

class _HoverWidgetState extends State<HoverWidget> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Visibility(
            visible: !_isHovering,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: widget.whenIdle,
          ),
          Visibility(
            visible: _isHovering,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: widget.whenHovering,
          ),
        ],
      ),
    );
  }
}
