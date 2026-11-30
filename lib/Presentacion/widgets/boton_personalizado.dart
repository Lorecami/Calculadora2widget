import 'package:flutter/material.dart';

class BotonPersonalizado extends StatelessWidget {
  const BotonPersonalizado({
    super.key,
    this.texto,
    this.icono,
    required this.tooltip,
    required this.color,
    required this.colorOscuro,
    required this.onPressed,
    this.tamano = 56,
  });

  final String? texto;
  final IconData? icono;
  final String tooltip;
  final Color color;
  final Color colorOscuro;
  final VoidCallback onPressed;
  final double tamano;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: color,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: Container(
            width: tamano,
            height: tamano,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: colorOscuro.withValues(alpha: 0.45),
                width: 1.5,
              ),
            ),
            alignment: Alignment.center,
            child: texto != null
                ? Text(
                    texto!,
                    style: TextStyle(
                      fontSize: tamano * 0.45,
                      fontWeight: FontWeight.w800,
                      color: colorOscuro,
                    ),
                  )
                : Icon(
                    icono,
                    size: tamano * 0.5,
                    color: colorOscuro,
                  ),
          ),
        ),
      ),
    );
  }
}