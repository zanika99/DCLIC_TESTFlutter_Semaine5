import 'package:flutter_test/flutter_test.dart';
import 'package:moyenetudiant/main.dart';

void main() {
  group('calculatemoyenne', () {
    test('return la moyenne général', () {
      final etudiants = [
        Etudiant(nom: 'Alice', moyenne: 17.25),
        Etudiant(nom: 'Bob', moyenne: 16.5),
        Etudiant(nom: 'Charlie', moyenne: 11.75),
        Etudiant(nom: 'David', moyenne: 12.75),
        Etudiant(nom: 'Eve', moyenne: 13.5),
      ];
      //on appelle la méthode
      final moyenne = calculateMoyenne(etudiants);

      //vérfier le résultat attendu
      expect(moyenne, 14.35);
    });

    //on test le cas où la liste des étudiants contient un seul étudiant
    test('le cas d\'un seul étudiant', () {
      final etudiant = [Etudiant(nom: 'Alice', moyenne: 17.25)];
      final moyenne = calculateMoyenne(etudiant);

      expect(moyenne, 17.25);
    });
  });
}
