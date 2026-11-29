
import 'package:flutter/material.dart';
import 'boton_personalizado.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() =>
      _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  int incrementos = 0;
  int decrementos = 25;

  final Color turquesa = const Color(0xFF5EEAD4);
  final Color naranja = const Color(0xFFFDBA74);

  int get resultado => incrementos + decrementos;

  void sumar() {
    setState(() {
      incrementos++;
    });
  }

  void restar() {
    setState(() {
      decrementos--;
    });
  }

  void reiniciar() {
    setState(() {
      incrementos = 0;
      decrementos = 25;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 410,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Cabecera principal
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              'FLUTTER / DART',
                              style: TextStyle(
                                color: Color(0xFF94A3B8),
                                fontSize: 12,
                                letterSpacing: 2,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Contador digital',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Daniel Perez',
                              style: TextStyle(
                                color: Color(0xFF94A3B8),
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF253449),
                          borderRadius:
                              BorderRadius.circular(14),
                        ),
                        child: Text(
                          'DP',
                          style: TextStyle(
                            color: turquesa,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // Resultado principal
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: const Color(0xFF172B3D),
                      borderRadius:
                          BorderRadius.circular(22),
                      border: Border.all(
                        color: const Color(0xFF2B5260),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'RESULTADO ACTUAL',
                          style: TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 12,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 10),
                        AnimatedSwitcher(
                          duration: const Duration(
                            milliseconds: 250,
                          ),
                          child: Text(
                            resultado.toString(),
                            key: ValueKey(resultado),
                            style: TextStyle(
                              color: resultado < 0
                                  ? naranja
                                  : turquesa,
                              fontSize: 64,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'Valor acumulado',
                          style: TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Tarjetas de operaciones
                  Row(
                    children: [
                      Expanded(
                        child: tarjetaContador(
                          titulo: 'Incrementos',
                          valor: incrementos,
                          color: turquesa,
                          icono: Icons.add,
                          accion: sumar,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: tarjetaContador(
                          titulo: 'Decrementos',
                          valor: decrementos,
                          color: naranja,
                          icono: Icons.remove,
                          accion: restar,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Botón para reiniciar
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: reiniciar,
                      icon: const Icon(Icons.restart_alt),
                      label: const Text(
                        'Reiniciar contador',
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor:
                            const Color(0xFFCBD5E1),
                        side: const BorderSide(
                          color: Color(0xFF475569),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget reutilizable para las tarjetas
  Widget tarjetaContador({
    required String titulo,
    required int valor,
    required Color color,
    required IconData icono,
    required VoidCallback accion,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF182336),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: TextStyle(
              color: color,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 18),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Text(
              valor.toString(),
              key: ValueKey(valor),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 18),
          BotonPersonalizado(
            icono: icono,
            color: color,
            onPressed: accion,
          ),
        ],
      ),
    );
  }
}
