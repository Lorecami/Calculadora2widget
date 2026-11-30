import 'package:flutter/material.dart';
import 'package:flutter_application_1/Presentacion/widgets/boton_personalizado.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

Future<void> abrirApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const MyApp());
}

Future<void> tocar(WidgetTester tester, String boton, {int veces = 1}) async {
  await tester.ensureVisible(find.text(boton));
  for (var i = 0; i < veces; i++) {
    await tester.tap(find.text(boton));
    await tester.pump();
  }
}

void main() {
  testWidgets('Empieza con clicks + en 0 y clicks - en 25', (tester) async {
    await abrirApp(tester);

    expect(find.text('Dayana Carrera'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    expect(find.text('25'), findsOneWidget);
    expect(find.text('Pulsa = para calcular'), findsOneWidget);
  });

  testWidgets('Los 4 botones usan BotonPersonalizado', (tester) async {
    await abrirApp(tester);

    expect(find.byType(BotonPersonalizado), findsNWidgets(4));
    for (final texto in ['+', '-', '=']) {
      expect(
        find.ancestor(
          of: find.text(texto),
          matching: find.byType(BotonPersonalizado),
        ),
        findsOneWidget,
      );
    }
    expect(
      find.ancestor(
        of: find.byIcon(Icons.refresh),
        matching: find.byType(BotonPersonalizado),
      ),
      findsOneWidget,
    );
  });

  testWidgets('Calcula la resta entre clicks - y clicks +', (tester) async {
    await abrirApp(tester);

    await tocar(tester, '+', veces: 3);
    await tocar(tester, '-', veces: 2);
    await tocar(tester, '=');

    expect(find.text('20'), findsOneWidget);
    expect(find.text('23 − 3 = 20 (positivo)'), findsOneWidget);
  });

testWidgets('Reiniciar vuelve a 0 y 25, y se puede deshacer', (tester) async {
    await abrirApp(tester);

    await tocar(tester, '+', veces: 4);
    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle(); // Espera a que aparezca el SnackBar

    expect(find.text('0'), findsOneWidget);
    expect(find.text('25'), findsOneWidget);

    await tester.tap(find.text('Deshacer'));
    await tester.pumpAndSettle(); // Espera a que se ejecute Deshacer

    expect(find.text('4'), findsOneWidget);
  });
}