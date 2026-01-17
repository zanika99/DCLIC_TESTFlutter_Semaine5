import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moyenetudiant/main.dart';

void main() {
  testWidgets('Test de widget ', (
    WidgetTester tester,
  ) async {
    //le widget PageAcceuil
    await tester.pumpWidget(MaterialApp(home: PageAcceuil()));

    //Attendre la fin des animations ou transition
    await tester.pumpAndSettle();

    //tester le widget text dans l'appBar
    final textFinder = find.text('Liste des étudiants');
    expect(textFinder, findsOneWidget);

    //tester le bouton 'Calculer la moyenne de la classe'
    expect(find.byType(ElevatedButton), findsOneWidget);
    await tester.tap(find.byKey(Key('btnMoyenne'))); //tap du bouton
    await tester.pump(); //permet l'apparition de la dialogue
    expect(find.byType(AlertDialog), findsOneWidget); //vérifie su le dialog s'affiche
  });
}
