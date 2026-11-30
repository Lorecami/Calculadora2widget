import 'package:flutter/material.dart';

/// Botón circular reutilizable: el mismo widget sirve para +, - e =.
/// Cada botón cambia solo por el símbolo que muestra y la acción que ejecuta.
class BotonPersonalizado extends StatelessWidget {
  const BotonPersonalizado({
    super.key,
    required this.simbolo,
    required this.onPressed,
  });

  final String simbolo;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 56,
      height: 56,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          shape: const CircleBorder(),
          padding: EdgeInsets.zero,
        ),
        child: Text(simbolo, style: const TextStyle(fontSize: 22)),
      ),
    );
  }
}
