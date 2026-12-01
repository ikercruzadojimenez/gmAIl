// Pruebas básicas de la interfaz de gmAIl.
//
// Los tests se ejecutan en el escritorio (no Android), así que se comprueba
// la vista con barra lateral: secciones y navegación entre pantallas.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gmail_app/main.dart';
import 'package:gmail_app/objetivos_view.dart';
import 'package:gmail_app/correos_view.dart';
import 'package:gmail_app/buscador_view.dart';

void main() {
  // Tamaño de ventana de escritorio, como en las capturas de Windows.
  void usarVentanaEscritorio(WidgetTester tester) {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
  }

  testWidgets('Arranca en Objetivos con la barra lateral', (tester) async {
    usarVentanaEscritorio(tester);
    await tester.pumpWidget(const GmAIlApp());
    await tester.pumpAndSettle();

    // Las tres secciones aparecen en la barra lateral.
    expect(find.widgetWithText(ListTile, 'Objetivos'), findsOneWidget);
    expect(find.widgetWithText(ListTile, 'Correos'), findsOneWidget);
    expect(find.widgetWithText(ListTile, 'Buscador'), findsOneWidget);

    // La pantalla inicial es la de Objetivos.
    expect(find.byType(PantallaObjetivos), findsOneWidget);
    expect(find.byType(PantallaCorreosCRM), findsNothing);
    expect(find.byType(PantallaBuscador), findsNothing);
  });

  testWidgets('La barra lateral cambia de pantalla', (tester) async {
    usarVentanaEscritorio(tester);
    await tester.pumpWidget(const GmAIlApp());
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ListTile, 'Correos'));
    await tester.pumpAndSettle();
    expect(find.byType(PantallaCorreosCRM), findsOneWidget);
    expect(find.byType(PantallaObjetivos), findsNothing);

    await tester.tap(find.widgetWithText(ListTile, 'Buscador'));
    await tester.pumpAndSettle();
    expect(find.byType(PantallaBuscador), findsOneWidget);
    expect(find.byType(PantallaCorreosCRM), findsNothing);

    await tester.tap(find.widgetWithText(ListTile, 'Objetivos'));
    await tester.pumpAndSettle();
    expect(find.byType(PantallaObjetivos), findsOneWidget);
  });
}
