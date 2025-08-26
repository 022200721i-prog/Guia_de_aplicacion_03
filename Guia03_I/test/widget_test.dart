import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:Guia03_I/main.dart';

void main() {
  testWidgets('Carga inicial de la pantalla con Tabs', (WidgetTester tester) async {
    // Construir la app
    await tester.pumpWidget(const MyApp());

    // Verificar que al menos una pestaña está en pantalla
    expect(find.text('Tab 1'), findsOneWidget);
    expect(find.text('Tab 10'), findsOneWidget);

    // Simular tap en Tab 5
    await tester.tap(find.text('Tab 5'));
    await tester.pumpAndSettle();

    // Verificar que aparece el ícono del avión (de esa pestaña)
    expect(find.byIcon(Icons.airplanemode_active), findsOneWidget);
  });
}