import 'package:flutter/material.dart';

/// Caja con borde que muestra un texto centrado.
/// Se usa para las etiquetas ("Numero de clicks +", "Total") y para los valores.
class Caja extends StatelessWidget {
  const Caja({super.key, required this.texto});

  final String texto;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      height: 60,
      alignment: Alignment.center,
      decoration: BoxDecoration(border: Border.all()),
      child: Text(texto, style: const TextStyle(fontSize: 18)),
    );
  }
}
