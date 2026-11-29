// TODO Implement this library.
import 'package:flutter/material.dart';

class BotonPersonalizado extends StatelessWidget {
  final IconData icono;
  final Color color;
  final VoidCallback onPressed;

  const BotonPersonalizado({
    super.key,
    required this.icono,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: const Color(0xFF0B1220),
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Icon(
          icono,
          size: 30,
        ),
      ),
    );
  }
}
