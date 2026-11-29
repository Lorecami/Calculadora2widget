import 'package:flutter/material.dart';

class BotonPersonalizado extends StatefulWidget {
  final String label;
  final Color color;
  final VoidCallback onPressed;

  const BotonPersonalizado({
    super.key,
    required this.label,
    required this.color,
    required this.onPressed,
  });

  @override
  State<BotonPersonalizado> createState() => _BotonPersonalizadoState();
}

class _BotonPersonalizadoState extends State<BotonPersonalizado> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _isPressed
              ? widget.color.withOpacity(0.4)
              : widget.color.withOpacity(0.15),
          border: Border.all(color: widget.color, width: 1.8),
        ),
        alignment: Alignment.center,
        child: Text(
          widget.label,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: widget.color,
          ),
        ),
      ),
    );
  }
}