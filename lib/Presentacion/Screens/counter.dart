import 'package:flutter/material.dart';

class Rojas extends StatefulWidget {
  const Rojas({super.key});
  @override
  State<Rojas> createState() => _RojasState();
}

class _RojasState extends State<Rojas> {
  int contador = 0;
  int contadorClicsResta = 0;
  int total = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App Bar de Juan Rojas'),
        centerTitle: true,
      ),
      body: Center(
        
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [            
            ContadorTexto(
              texto: 'Número de clicks +',
              valor: contador,
            ),
            ContadorTexto(
              texto: 'Número de clicks -',
              valor: contadorClicsResta,
            ),
            ContadorTexto(
              texto: 'Total de clicks',
              valor: total,
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          MiBoton(
            icono: Icons.refresh_rounded,
            onPressed: () {
              setState(() {
                contador = 0;
                contadorClicsResta = 0;
                total = 0;
              });
            },
          ),
          const SizedBox(height: 10),
          MiBoton(
            icono: Icons.plus_one,
            onPressed: () {
              setState(() {
                contador++;
              });
            },
          ),
          const SizedBox(height: 10),
          MiBoton(
            icono: Icons.exposure_minus_1,
            onPressed: () {
              setState(() {
                contadorClicsResta--;
              });
            },
          ),
          const SizedBox(height: 10),
          MiBoton(
            icono: Icons.calculate,
            onPressed: () {
              setState(() {
                total = contador + contadorClicsResta;
              });
            },
          )
        ],
      ),
  
    );
  }
}

class MiBoton extends StatelessWidget {
  final IconData icono;
  final VoidCallback onPressed;

  const MiBoton({
    super.key,
    required this.icono,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      child: Icon(icono),
      );
  }
}

// WIDGET REUTILIZABLE PARA LOS CONTADORES
class ContadorTexto extends StatelessWidget {
  final String texto;
  final int valor;

  const ContadorTexto({
    super.key,
    required this.texto,
    required this.valor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            texto,
            style: const TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 10),
          Text(
            '$valor',
            style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}