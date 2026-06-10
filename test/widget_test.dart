import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:event/main.dart';

void main() {
  testWidgets('affiche le compteur initial à 0', (WidgetTester tester) async {
    await tester.pumpWidget(const AsyncMonitorApp());

    expect(find.text('0'), findsOneWidget);
    expect(find.text('Démarrer'), findsOneWidget);
    expect(find.text('Requête Réseau Simulée'), findsOneWidget);
    expect(find.text('Bug Volontaire'), findsOneWidget);
  });

  testWidgets('le chronomètre démarre et s\'incrémente', (WidgetTester tester) async {
    await tester.pumpWidget(const AsyncMonitorApp());

    await tester.tap(find.text('Démarrer'));
    await tester.pump();

    expect(find.text('Pause'), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('Pause'));
    await tester.pump();

    expect(find.text('Démarrer'), findsOneWidget);
  });

  testWidgets('la requête réseau simulée affiche le chargement puis le message',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AsyncMonitorApp());

    await tester.tap(find.text('Requête Réseau Simulée'));
    await tester.pump();

    expect(find.byType(CupertinoActivityIndicator), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pump();

    expect(find.byType(CupertinoActivityIndicator), findsNothing);
    expect(find.text('Données reçues !'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
  });
}
