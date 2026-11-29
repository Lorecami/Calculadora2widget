import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Presentacion/widgets/boton_personalizado.dart';

/// Colores de la calculadora: tonos pastel con su versión oscura para textos.
abstract final class _Paleta {
  static const Color verde = Color(0xFF6FCF9F);
  static const Color verdeOscuro = Color(0xFF2F8A63);
  static const Color rojo = Color(0xFFF3919B);
  static const Color rojoOscuro = Color(0xFFC0475A);
  static const Color lavanda = Color(0xFFA78BFA);
  static const Color lavandaOscuro = Color(0xFF6D4FC2);
  static const Color rosa = Color(0xFFF48FB1);
  static const Color rosaOscuro = Color(0xFFC2185B);
  static const Color durazno = Color(0xFFFFC8A2);
  static const Color texto = Color(0xFF4A3B5C);
  static const Color textoSuave = Color(0xFF8A7B9C);
}

class Pantalla extends StatefulWidget {
  const Pantalla({super.key});

  @override
  State<Pantalla> createState() => _PantallaState();
}

class _PantallaState extends State<Pantalla>
    with SingleTickerProviderStateMixin {
  // Valores con los que arranca la calculadora (y a los que vuelve al
  // reiniciar).
  static const int _inicioMas = 0;
  static const int _inicioMenos = 25;

  int clicksMas = _inicioMas;
  int clicksMenos = _inicioMenos;
  int? total; // null = todavía no se ha calculado

  // Movimiento suave de los adornos del fondo y del corazón.
  late final AnimationController _flotar = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _flotar.dispose();
    super.dispose();
  }

  // El total queda desactualizado si los contadores cambiaron después de
  // pulsar "=".
  bool get _totalDesactualizado =>
      total != null && total != clicksMas - clicksMenos;

  void _sumarMas() => setState(() => clicksMas++);

  void _sumarMenos() => setState(() => clicksMenos++);

  void _calcular() => setState(() => total = clicksMas - clicksMenos);

  void _reiniciar() {
    final hayDatos =
        clicksMas != _inicioMas || clicksMenos != _inicioMenos || total != null;
    if (!hayDatos) return;

    final masAnterior = clicksMas;
    final menosAnterior = clicksMenos;
    final totalAnterior = total;
    setState(() {
      clicksMas = _inicioMas;
      clicksMenos = _inicioMenos;
      total = null;
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('Calculadora reiniciada'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: _Paleta.lavandaOscuro,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          action: SnackBarAction(
            label: 'Deshacer',
            textColor: _Paleta.durazno,
            onPressed: () => setState(() {
              clicksMas = masAnterior;
              clicksMenos = menosAnterior;
              total = totalAnterior;
            }),
          ),
        ),
      );
  }

  String get _ayudaTotal {
    if (total == null) return 'Pulsa = para calcular';
    if (_totalDesactualizado) return 'Los clicks cambiaron, pulsa = otra vez';
    final signo = total! > 0
        ? ' (positivo)'
        : total! < 0
        ? ' (negativo)'
        : '';
    return '$clicksMas − $clicksMenos = $total$signo';
  }

  Color get _colorTotal {
    if (total == null) return _Paleta.textoSuave;
    if (total! > 0) return _Paleta.verdeOscuro;
    if (total! < 0) return _Paleta.rojoOscuro;
    return _Paleta.texto;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: _Paleta.texto,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: const Text(
          'Camila Vivas ❤️',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
            fontSize: 20,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: BotonPersonalizado(
              icono: Icons.refresh,
              tooltip: 'Reiniciar',
              color: _Paleta.rosa,
              colorOscuro: _Paleta.rosaOscuro,
              tamano: 42,
              onPressed: _reiniciar,
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(child: _FondoDecorado(animacion: _flotar)),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _Encabezado(animacion: _flotar),
                      const SizedBox(height: 24),
                      _Tarjeta(
                        titulo: 'Numero de clicks +',
                        valor: '$clicksMas',
                        color: _Paleta.verde,
                        colorOscuro: _Paleta.verdeOscuro,
                        boton: BotonPersonalizado(
                          texto: '+',
                          tooltip: 'Sumar un click +',
                          color: _Paleta.verde,
                          colorOscuro: _Paleta.verdeOscuro,
                          onPressed: _sumarMas,
                        ),
                      ),
                      const SizedBox(height: 18),
                      _Tarjeta(
                        titulo: 'Numero de clicks -',
                        valor: '$clicksMenos',
                        color: _Paleta.rojo,
                        colorOscuro: _Paleta.rojoOscuro,
                        boton: BotonPersonalizado(
                          texto: '-',
                          tooltip: 'Sumar un click -',
                          color: _Paleta.rojo,
                          colorOscuro: _Paleta.rojoOscuro,
                          onPressed: _sumarMenos,
                        ),
                      ),
                      const SizedBox(height: 18),
                      _Tarjeta(
                        titulo: 'Total',
                        valor: total == null ? '—' : '$total',
                        color: _Paleta.lavanda,
                        colorOscuro: _Paleta.lavandaOscuro,
                        colorValor: _colorTotal,
                        destacado: true,
                        ayuda: _ayudaTotal,
                        ayudaAviso: _totalDesactualizado,
                        boton: BotonPersonalizado(
                          texto: '=',
                          tooltip: 'Calcular total',
                          color: _Paleta.lavanda,
                          colorOscuro: _Paleta.lavandaOscuro,
                          onPressed: _calcular,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Fondo con degradado y adornos 3D flotando
// ---------------------------------------------------------------------------

class _FondoDecorado extends StatelessWidget {
  const _FondoDecorado({required this.animacion});

  final Animation<double> animacion;

  // (x, y) en fracción de la pantalla, tamaño, color y desfase del movimiento.
  static const _esferas = [
    (0.78, 0.06, 110.0, _Paleta.lavanda, 0.0),
    (-0.12, 0.22, 140.0, _Paleta.rosa, 0.4),
    (0.86, 0.48, 70.0, _Paleta.durazno, 0.7),
    (0.04, 0.70, 60.0, _Paleta.verde, 0.2),
    (0.70, 0.84, 130.0, _Paleta.rosa, 0.9),
    (0.30, 0.95, 46.0, _Paleta.lavanda, 0.5),
  ];

  // (x, y, tamaño, desfase) de los destellos.
  static const _brillos = [
    (0.20, 0.10, 18.0, 0.0),
    (0.62, 0.30, 14.0, 0.5),
    (0.12, 0.52, 16.0, 0.8),
    (0.90, 0.68, 20.0, 0.3),
    (0.46, 0.78, 12.0, 0.6),
  ];

  // (x, y, tamaño, giro) de los corazones.
  static const _corazones = [
    (0.08, 0.38, 22.0, -0.4),
    (0.88, 0.22, 18.0, 0.3),
    (0.55, 0.92, 20.0, -0.2),
  ];

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF1E6FF), Color(0xFFFDE2EE), Color(0xFFFFEEDF)],
          ),
        ),
        child: LayoutBuilder(
          builder: (context, c) => AnimatedBuilder(
            animation: animacion,
            builder: (context, _) {
              final t = Curves.easeInOut.transform(animacion.value);
              double ola(double desfase) =>
                  math.sin((t + desfase) * math.pi * 2);

              return Stack(
                children: [
                  for (final (x, y, tam, color, desfase) in _esferas)
                    Positioned(
                      left: c.maxWidth * x,
                      top: c.maxHeight * y + 14 * ola(desfase),
                      child: Opacity(
                        opacity: 0.55,
                        child: _Esfera3D(tamano: tam, color: color),
                      ),
                    ),
                  for (final (x, y, tam, desfase) in _brillos)
                    Positioned(
                      left: c.maxWidth * x,
                      top: c.maxHeight * y,
                      child: Opacity(
                        opacity: 0.45 + 0.4 * ((ola(desfase) + 1) / 2),
                        child: Icon(
                          Icons.auto_awesome,
                          size: tam,
                          color: Colors.white,
                          shadows: const [
                            Shadow(color: _Paleta.lavanda, blurRadius: 8),
                          ],
                        ),
                      ),
                    ),
                  for (final (x, y, tam, giro) in _corazones)
                    Positioned(
                      left: c.maxWidth * x,
                      top: c.maxHeight * y + 6 * ola(giro),
                      child: Transform.rotate(
                        angle: giro,
                        child: Icon(
                          Icons.favorite,
                          size: tam,
                          color: _Paleta.rosa.withValues(alpha: 0.35),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Elementos 3D
// ---------------------------------------------------------------------------

/// Esfera con brillo y sombra para dar sensación de volumen.
class _Esfera3D extends StatelessWidget {
  const _Esfera3D({required this.tamano, required this.color});

  final double tamano;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tamano,
      height: tamano,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          center: const Alignment(-0.35, -0.45),
          radius: 0.95,
          colors: [
            Colors.white,
            Color.lerp(color, Colors.white, 0.45)!,
            color,
            Color.lerp(color, Colors.black, 0.18)!,
          ],
          stops: const [0.0, 0.22, 0.68, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.35),
            blurRadius: tamano * 0.35,
            offset: Offset(0, tamano * 0.18),
          ),
        ],
      ),
    );
  }
}

/// Corazón con degradado, sombra y reflejo de luz.
class _Corazon3D extends StatelessWidget {
  const _Corazon3D();

  static const double _tamano = 64;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _tamano * 1.2,
      height: _tamano * 1.3,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Sombra difuminada debajo.
          Transform.translate(
            offset: const Offset(0, _tamano * 0.14),
            child: ImageFiltered(
              imageFilter: ui.ImageFilter.blur(sigmaX: 6, sigmaY: 6),
              child: Icon(
                Icons.favorite,
                size: _tamano,
                color: const Color(0xFFC2185B).withValues(alpha: 0.35),
              ),
            ),
          ),
          // Corazón con volumen.
          ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (rect) => const RadialGradient(
              center: Alignment(-0.3, -0.45),
              radius: 0.9,
              colors: [Color(0xFFFFD1DF), Color(0xFFF06292), Color(0xFFC2185B)],
              stops: [0.0, 0.5, 1.0],
            ).createShader(rect),
            child: const Icon(
              Icons.favorite,
              size: _tamano,
              color: Colors.white,
            ),
          ),
          // Reflejo de luz.
          Positioned(
            top: _tamano * 0.36,
            left: _tamano * 0.3,
            child: Transform.rotate(
              angle: -0.6,
              child: Container(
                width: _tamano * 0.2,
                height: _tamano * 0.1,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(_tamano),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Encabezado extends StatelessWidget {
  const _Encabezado({required this.animacion});

  final Animation<double> animacion;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedBuilder(
          animation: animacion,
          builder: (context, child) {
            final t = Curves.easeInOut.transform(animacion.value);
            return Transform.translate(
              offset: Offset(0, -6 * t),
              child: Transform.scale(scale: 1 + 0.04 * t, child: child),
            );
          },
          child: const _Corazon3D(),
        ),
        const SizedBox(height: 8),
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (rect) => const LinearGradient(
            colors: [_Paleta.lavandaOscuro, Color(0xFFD0457A)],
          ).createShader(rect),
          child: const Text(
            'Calculadora de clicks',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Suma, resta y descubre tu total ✨',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: _Paleta.textoSuave),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Tarjeta de vidrio (el botón está en widgets/boton_personalizado.dart)
// ---------------------------------------------------------------------------

class _Tarjeta extends StatelessWidget {
  const _Tarjeta({
    required this.titulo,
    required this.valor,
    required this.color,
    required this.colorOscuro,
    required this.boton,
    this.colorValor = _Paleta.texto,
    this.destacado = false,
    this.ayuda,
    this.ayudaAviso = false,
  });

  final String titulo;
  final String valor;
  final Color color;
  final Color colorOscuro;
  final Color colorValor;
  final Widget boton;
  final bool destacado;
  final String? ayuda;
  final bool ayudaAviso;

  static const double _radio = 28;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_radio),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: destacado ? 0.35 : 0.25),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_radio),
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            padding: const EdgeInsets.fromLTRB(22, 18, 18, 18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(_radio),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withValues(alpha: 0.78),
                  Color.lerp(
                    Colors.white,
                    color,
                    destacado ? 0.25 : 0.12,
                  )!.withValues(alpha: 0.5),
                ],
              ),
              border: Border.all(
                color: destacado
                    ? color.withValues(alpha: 0.6)
                    : Colors.white.withValues(alpha: 0.85),
                width: destacado ? 1.6 : 1.2,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _Esfera3D(tamano: 12, color: color),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              titulo,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.3,
                                color: colorOscuro,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        transitionBuilder: (child, animation) =>
                            ScaleTransition(
                              scale: CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeOutBack,
                              ),
                              child: child,
                            ),
                        child: Text(
                          valor,
                          key: ValueKey(valor),
                          style: TextStyle(
                            fontSize: destacado ? 46 : 40,
                            fontWeight: FontWeight.w800,
                            color: colorValor,
                            shadows: [
                              Shadow(
                                color: colorValor.withValues(alpha: 0.25),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (ayuda != null)
                        Text(
                          ayuda!,
                          style: TextStyle(
                            fontSize: 13,
                            color: ayudaAviso
                                ? const Color(0xFFD9822B)
                                : _Paleta.textoSuave,
                            fontWeight: ayudaAviso
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                boton,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
