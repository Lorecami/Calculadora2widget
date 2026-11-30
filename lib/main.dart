import 'package:flutter/material.dart';
import 'package:calculadora_suntaxi/Presentacion/Screens/pantalla.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Pantalla(title: 'Calculadora de clicks'),
    );
  }
}
