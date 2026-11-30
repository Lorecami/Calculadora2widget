import 'package:flutter/material.dart';
import 'package:flutter_application_1/Presentacion/widgets/boton_personalizado.dart';

abstract final class _Paleta {
  static const Color fondo = Color(0xFFF5F7FA);
  static const Color tarjeta = Colors.white;
  static const Color borde = Color(0xFFE2E8F0);

  static const Color verdeClaro = Color(0xFFA7F3D0);
  static const Color verdeOscuro = Color(0xFF059669);

  static const Color naranja = Color(0xFFFDBA74);
  static const Color naranjaOscuro = Color(0xFFC2410C);

  static const Color celeste = Color(0xFF7DD3FC);
  static const Color celesteOscuro = Color(0xFF0284C7);

  static const Color lavanda = Color(0xFFC4B5FD);
  static const Color lavandaOscuro = Color(0xFF6D28D9);

  static const Color texto = Color(0xFF1E293B);
  static const Color textoSuave = Color(0xFF64748B);
}

class Pantalla extends StatefulWidget {
  const Pantalla({super.key});

  @override
  State<Pantalla> createState() => _PantallaState();
}

class _PantallaState extends State<Pantalla> {
  static const int _inicioMas = 0;
  static const int _inicioMenos = 25;

  int clicksMas = _inicioMas;
  int clicksMenos = _inicioMenos;
  int? total;

  bool get _totalDesactualizado =>
      total != null && total != clicksMenos - clicksMas;

  void _incrementarMas() => setState(() => clicksMas++);

  void _decrementarMenos() {
    if (clicksMenos == 0) return;
    setState(() => clicksMenos--);
  }

  void _calcular() => setState(() => total = clicksMenos - clicksMas);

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
          backgroundColor: _Paleta.texto,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          action: SnackBarAction(
            label: 'Deshacer',
            textColor: _Paleta.celeste,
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
    return '$clicksMenos − $clicksMas = $total$signo';
  }

  Color get _colorTotal {
    if (total == null) return _Paleta.textoSuave;
    if (total! > 0) return _Paleta.verdeOscuro;
    if (total! < 0) return _Paleta.naranjaOscuro;
    return _Paleta.texto;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _Paleta.fondo,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: _Paleta.texto,
        elevation: 0,
        toolbarHeight: 70,
        centerTitle: true,
        title: const Text(
          'Calculadora Dayana Carrera',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: BotonPersonalizado(
              icono: Icons.refresh,
              tooltip: 'Reiniciar',
              color: _Paleta.celeste,
              colorOscuro: _Paleta.celesteOscuro,
              tamano: 44,
              onPressed: _reiniciar,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Calculadora de clicks',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: _Paleta.texto,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _Tarjeta(
                    titulo: 'Número de clicks +',
                    valor: '$clicksMas',
                    color: _Paleta.verdeClaro,
                    colorOscuro: _Paleta.verdeOscuro,
                    boton: BotonPersonalizado(
                      texto: '+',
                      tooltip: 'Sumar un click +',
                      color: _Paleta.verdeClaro,
                      colorOscuro: _Paleta.verdeOscuro,
                      onPressed: _incrementarMas,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _Tarjeta(
                    titulo: 'Número de clicks -',
                    valor: '$clicksMenos',
                    color: _Paleta.naranja,
                    colorOscuro: _Paleta.naranjaOscuro,
                    boton: BotonPersonalizado(
                      texto: '-',
                      tooltip: 'Restar un click -',
                      color: _Paleta.naranja,
                      colorOscuro: _Paleta.naranjaOscuro,
                      onPressed: _decrementarMenos,
                    ),
                  ),
                  const SizedBox(height: 16),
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
    );
  }
}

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

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 18, 18, 18),
      decoration: BoxDecoration(
        color: _Paleta.tarjeta,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: destacado ? color : _Paleta.borde,
          width: destacado ? 2 : 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: colorOscuro,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        titulo,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: colorOscuro,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  valor,
                  style: TextStyle(
                    fontSize: destacado ? 44 : 38,
                    fontWeight: FontWeight.w800,
                    color: colorValor,
                  ),
                ),
                if (ayuda != null)
                  Text(
                    ayuda!,
                    style: TextStyle(
                      fontSize: 13,
                      color: ayudaAviso
                          ? const Color(0xFFD97706)
                          : _Paleta.textoSuave,
                      fontWeight:
                          ayudaAviso ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          boton,
        ],
      ),
    );
  }
}