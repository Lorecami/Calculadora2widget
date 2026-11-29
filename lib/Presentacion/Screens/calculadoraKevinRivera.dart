import 'package:flutter/material.dart';

class calculadoraKevin extends StatefulWidget {
  const calculadoraKevin({super.key});

  @override
  State<calculadoraKevin> createState() => _calculadoraKevinState();
}

class _calculadoraKevinState extends State<calculadoraKevin> {
  int contadorSuma = 0;
  int contadorResta = 25;
  int total = 0;

  bool calculado = false;

  void incrementar() {
    setState(() {
      contadorSuma++;
      calculado = false;
    });
  }

  void decrementar() {
    setState(() {
      if (contadorResta > 0) {
        contadorResta--;
      }
      calculado = false;
    });
  }

  void calcular() {
    setState(() {
      total = contadorResta - contadorSuma;
      calculado = true;
    });
  }

  void reiniciar() {
    setState(() {
      contadorSuma = 0;
      contadorResta = 25;
      total = 0;
      calculado = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color fondo = Color(0xFFF3F5F9);
    const Color azulOscuro = Color(0xFF172B4D);
    const Color verde = Color(0xFF159D91);
    const Color rojo = Color(0xFFE46B72);
    const Color azul = Color(0xFF4776C5);

    return Scaffold(
      backgroundColor: fondo,

      appBar: AppBar(
        backgroundColor: fondo,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Calculadora Kevin Rivera',
          style: TextStyle(
            color: azulOscuro,
            fontWeight: FontWeight.bold,
            fontSize: 19,
          ),
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: IconButton(
              onPressed: reiniciar,
              tooltip: 'Reiniciar',
              style: IconButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: azulOscuro,
                fixedSize: const Size(45, 45),
              ),
              icon: const Icon(Icons.refresh_rounded),
            ),
          ),
        ],
      ),

      body: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 30,
                    ),
                    decoration: BoxDecoration(
                      color: azulOscuro,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: azulOscuro.withValues(alpha: 0.20),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          'RESULTADO',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 15,
                            letterSpacing: 2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 15),

                        Text(
                          calculado ? '$total' : '0',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 65,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 15),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.10),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '$contadorResta - $contadorSuma',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  Row(
                    children: [
                      Expanded(
                        child: TarjetaContador(
                          titulo: 'SUMAS',
                          valor: contadorSuma,
                          icono: Icons.add_circle_outline,
                          color: verde,
                          fondo: const Color(0xFFE1F3F0),
                        ),
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: TarjetaContador(
                          titulo: 'RESTAS',
                          valor: contadorResta,
                          icono: Icons.remove_circle_outline,
                          color: rojo,
                          fondo: const Color(0xFFFCE9EA),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: 25,
            bottom: 30,
            child: Column(
              children: [
                BotonCalculadora(
                  icono: Icons.add_rounded,
                  color: verde,
                  onPressed: incrementar,
                ),

                const SizedBox(height: 10),

                BotonCalculadora(
                  icono: Icons.remove_rounded,
                  color: rojo,
                  onPressed: decrementar,
                ),

                const SizedBox(height: 10),

                BotonCalculadora(
                  icono: Icons.drag_handle_rounded,
                  color: azul,
                  onPressed: calcular,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// WIDGET REUTILIZABLE PARA LOS BOTONES
class BotonCalculadora extends StatelessWidget {
  final IconData icono;
  final Color color;
  final VoidCallback onPressed;

  const BotonCalculadora({
    super.key,
    required this.icono,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 62,
      height: 62,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 5,
          shadowColor: color.withValues(alpha: 0.35),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: EdgeInsets.zero,
        ),
        child: Icon(icono, size: 34),
      ),
    );
  }
}

// WIDGET REUTILIZABLE PARA LOS CONTADORES
class TarjetaContador extends StatelessWidget {
  final String titulo;
  final int valor;
  final IconData icono;
  final Color color;
  final Color fondo;

  const TarjetaContador({
    super.key,
    required this.titulo,
    required this.valor,
    required this.icono,
    required this.color,
    required this.fondo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.15)),
      ),

      child: Column(
        children: [
          Icon(icono, color: color, size: 30),

          const SizedBox(height: 8),

          Text(
            titulo,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 13,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            '$valor',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 27,
            ),
          ),
        ],
      ),
    );
  }
}
