import 'package:flutter/material.dart';

class DkHoverIcon extends StatefulWidget {
  const DkHoverIcon({super.key, required this.icon, this.iconSize = 18});
  final IconData icon;
  final double iconSize;

  @override
  State<DkHoverIcon> createState() => _DkHoverIconState();
}

class _DkHoverIconState extends State<DkHoverIcon> {
  double _targetOpacity = 0.39;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.iconSize + 8, // finite width
      height: widget.iconSize + 8, // finite height
      child: MouseRegion(
        onEnter: (_) => setState(() => _targetOpacity = 0.59),
        onExit: (_) => setState(() => _targetOpacity = 0.39),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 200),
          opacity: _targetOpacity,
          curve: Curves.easeOut,
          child: Icon(widget.icon, color: Colors.white, size: widget.iconSize),
        ),
      ),
    );
  }
}

class DkHoverText extends StatefulWidget {
  const DkHoverText({
    super.key,
    required this.text,
    this.width = 100,
    this.height,
  });
  final String text;
  final double? width;
  final double? height;

  @override
  State<DkHoverText> createState() => _DkHoverTextState();
}

class _DkHoverTextState extends State<DkHoverText> {
  double _targetOpacity = 0.59;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height ?? 20,
      child: Align(
        alignment: Alignment.centerRight,
        child: MouseRegion(
          onEnter: (_) => setState(() => _targetOpacity = 0.99),
          onExit: (_) => setState(() => _targetOpacity = 0.59),
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: _targetOpacity,
            curve: Curves.easeOut,
            child: Text(
              widget.text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
