import 'package:flutter/material.dart';

/// Botón redondo con aspecto de esfera 3D que se hunde al tocarlo.
///
/// Es el único widget de botón de la app: el +, el -, el = y el de reiniciar
/// son todos `BotonPersonalizado`. Cada botón cambia solo por los parámetros
/// que recibe (texto o icono, colores, tamaño y la acción al tocarlo), así no
/// se repite el mismo código para cada botón.
///
/// Es un [StatefulWidget] porque recuerda si está presionado para animar el
/// hundimiento.
class BotonPersonalizado extends StatefulWidget {
  const BotonPersonalizado({
    super.key,
    required this.tooltip,
    required this.color,
    required this.colorOscuro,
    required this.onPressed,
    this.texto,
    this.icono,
    this.tamano = 70,
  }) : assert(
         (texto == null) != (icono == null),
         'El botón lleva texto o icono, uno de los dos.',
       );

  /// Texto corto que se muestra dentro del botón, por ejemplo "+".
  final String? texto;

  /// Icono que se muestra dentro del botón (en lugar del texto).
  final IconData? icono;

  /// Descripción que aparece al mantener el dedo o el mouse encima.
  final String tooltip;

  /// Color principal de la esfera.
  final Color color;

  /// Versión oscura del color, para el borde de la esfera y las sombras.
  final Color colorOscuro;

  /// Acción que se ejecuta al tocar el botón.
  final VoidCallback onPressed;

  /// Diámetro del botón.
  final double tamano;

  @override
  State<BotonPersonalizado> createState() => _BotonPersonalizadoState();
}

class _BotonPersonalizadoState extends State<BotonPersonalizado> {
  bool _presionado = false;

  void _presionar(bool valor) => setState(() => _presionado = valor);

  @override
  Widget build(BuildContext context) {
    final tamano = widget.tamano;
    final color = widget.color;
    final colorOscuro = widget.colorOscuro;
    final sombraContenido = [
      Shadow(
        color: colorOscuro.withValues(alpha: 0.6),
        blurRadius: 4,
        offset: const Offset(0, 2),
      ),
    ];

    return Tooltip(
      message: widget.tooltip,
      child: Semantics(
        button: true,
        label: widget.tooltip,
        child: GestureDetector(
          onTapDown: (_) => _presionar(true),
          onTapUp: (_) => _presionar(false),
          onTapCancel: () => _presionar(false),
          onTap: widget.onPressed,
          child: AnimatedScale(
            scale: _presionado ? 0.9 : 1,
            duration: const Duration(milliseconds: 120),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 120),
              width: tamano,
              height: tamano,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  center: const Alignment(-0.35, -0.45),
                  radius: 0.95,
                  colors: [
                    Color.lerp(color, Colors.white, 0.7)!,
                    color,
                    Color.lerp(color, colorOscuro, 0.55)!,
                  ],
                  stops: const [0.0, 0.55, 1.0],
                ),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.7),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: colorOscuro.withValues(alpha: 0.35),
                    blurRadius: tamano * (_presionado ? 0.09 : 0.23),
                    offset: Offset(0, tamano * (_presionado ? 0.04 : 0.13)),
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Reflejo de luz arriba a la izquierda.
                  Positioned(
                    top: tamano * 0.14,
                    left: tamano * 0.22,
                    child: Transform.rotate(
                      angle: -0.5,
                      child: Container(
                        width: tamano * 0.3,
                        height: tamano * 0.13,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(tamano),
                        ),
                      ),
                    ),
                  ),
                  if (widget.icono != null)
                    Icon(
                      widget.icono,
                      size: tamano * 0.45,
                      color: Colors.white,
                      shadows: sombraContenido,
                    )
                  else
                    Text(
                      widget.texto!,
                      style: TextStyle(
                        fontSize: tamano * 0.46,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        shadows: sombraContenido,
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
}
