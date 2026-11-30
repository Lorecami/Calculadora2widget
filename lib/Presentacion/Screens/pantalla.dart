import 'package:flutter/material.dart';
import 'package:calculadora_suntaxi/Presentacion/widgets/boton_personalizado.dart';
import 'package:calculadora_suntaxi/Presentacion/widgets/caja.dart';

class Pantalla extends StatefulWidget {
  const Pantalla({super.key, required this.title});

  final String title;

  @override
  State<Pantalla> createState() => _PantallaState();
}

class _PantallaState extends State<Pantalla> {
  int _clicksMas = 0; // segundo número (botón +)
  int _clicksMenos = 0; // primer número (botón -)
  int _total = 0;

  void _incrementarMas() => setState(() => _clicksMas++);
  void _incrementarMenos() => setState(() => _clicksMenos++);
  // Resta: primer número (clicks -) menos segundo número (clicks +). Ej: 4 - 6 = -2
  void _calcular() => setState(() => _total = _clicksMenos - _clicksMas);

  Widget _fila(String valor, String simbolo, VoidCallback accion) {
    return Row(
      mainAxisAlignment: .center,
      children: [
        Caja(texto: valor),
        const SizedBox(width: 16),
        BotonPersonalizado(simbolo: simbolo, onPressed: accion),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Espacio a la derecha de las etiquetas para alinearlas con las cajas de valores
    const offset = Padding(padding: EdgeInsets.only(right: 72));
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          spacing: 12,
          children: [
            Row(mainAxisAlignment: .center, children: [const Caja(texto: 'Numero de clicks +'), offset]),
            _fila('$_clicksMas', '+', _incrementarMas),
            Row(mainAxisAlignment: .center, children: [const Caja(texto: 'Numero de clicks -'), offset]),
            _fila('$_clicksMenos', '-', _incrementarMenos),
            Row(mainAxisAlignment: .center, children: [const Caja(texto: 'Total'), offset]),
            _fila('$_total', '=', _calcular),
          ],
        ),
      ),
    );
  }
}
