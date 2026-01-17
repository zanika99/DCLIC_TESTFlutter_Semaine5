import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:moyenetudiant/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'Test intégration sur le calcul de la moyenne et le detail d\'un étudiant',
    (WidgetTester tester) async {
      //lancement de l"application
      await tester.pumpWidget(MyApp());

      //Récupérer le bouton 'Calculer la moyenne de la classe"
      final btnMoyenne = find.byKey(Key('btnMoyenne'));
      await tester.tap(btnMoyenne);
      await tester.pumpAndSettle();
      //vérifier que le résultat s'affiche
      expect(
        find.textContaining('La moyenne des étudiants est :'),
        findsOneWidget,
      );

      //tester si le tap d'un nom d'un étudiant affiche bien le détails
      //tester un étudiant
      final eItem = find.byKey(ValueKey('e_Bob'));
      expect(eItem, findsOneWidget);
      
      //tester le tap de son nom
      await tester.tap(eItem);
      await tester.pumpAndSettle();

      //tester si l'écran Détails s'affiche
      expect(find.text('Moyenne: 16.5'), findsOneWidget);
    },
  );
}
