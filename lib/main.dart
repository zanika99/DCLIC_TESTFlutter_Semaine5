import 'package:flutter/material.dart';

void main() {
  runApp( const MyApp());
}

class Etudiant {
  final String nom;
  final double moyenne;

  Etudiant({required this.nom, required this.moyenne});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PageAcceuil(),
      routes: {'/details': (context) => DetailPage()},
    );
  }
}

class PageAcceuil extends StatelessWidget {
  PageAcceuil({super.key});

  final List<Etudiant> etudiants = [
    Etudiant(nom: 'Alice', moyenne: 17.25),
    Etudiant(nom: 'Bob', moyenne: 16.5),
    Etudiant(nom: 'Charlie', moyenne: 11.75),
    Etudiant(nom: 'David', moyenne: 12.75),
    Etudiant(nom: 'Eve', moyenne: 13.5),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Liste des étudiants'),
        centerTitle: true,),
      body: Padding(
        padding: EdgeInsets.all(16),
        //Elimination des deux lignes de code suivante car ils appartiennent aux widgets flex
        //  mainAxisAlignment: MainAxisAlignment.start,
        //  crossAxisAlignment: CrossAxisAlignment.stretch,
        //Nous allons encadré ce code dans un widget Column
        //pour contenir tous les enfants ci dessous
        child: Column(
          children: <Widget>[
            Text(
              'Liste des étudiants et leurs moyennes',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 16.0),
            Expanded(
              child: ListView.builder(
                itemCount: etudiants.length,
                itemBuilder: (context, index) {
                  final etudiant = etudiants[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: ListTile(
                      key: ValueKey('e_${etudiant.nom}'), //ajouter pour la test d'intégration
                      title: Text('Nom: ${etudiant.nom}', style: TextStyle(color: Colors.white),),
                      subtitle: Text('Moyenne: ${etudiant.moyenne}', style: TextStyle(color: Colors.white)),
                      leading: Icon(Icons.person_2_outlined, color: Colors.white,),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/details',
                          arguments: etudiant,
                        );
                      },
                    ),
                  );
                },
              ),
            ),    
            //on modifie ce bouton à ce qu'il soit actif si le liste n'est pas vide sinon il est inactif     
            ElevatedButton(
              key: Key("btnMoyenne"),  //j'y est ajouter ceci pour pouvoir la tester dans la test d'intégration
              onPressed: etudiants.isNotEmpty ? () {
                final average = calculateMoyenne(etudiants);
                moyenneAlertDialog(context, average);
              } : null,
              child: Text('Calculer la moyenne de la classe'),
            ),
          ],
        ),
      ),
    );
  }
}

double calculateMoyenne(List<Etudiant> etudiants) {
  double total = 0.0;
  //cette boucle for réinitialise la variable 'total' à 0 à chaque itération
  //donc ne cumule jamais les moyennes des étudiansts
  //l'utilisation de la syntaxe 'as int ' donne cette Eception:
  //Exception caught by gesture ══
  //type 'double' is not a subtype of type 'int' in type cast
  //donc il doit etre éliminer vue que le type de variable de la moyenne d'un etudiant est de type double non pas int. 

  /* for (var etudiant in etudiants) {
    var total = 0;
    total += etudiant.moyenne as int;
  }*/

  // correction proposée pour obtenir la somme des notes des étudiants pour en calculer la moyenne
  for (var etudiant in etudiants) {
    total += etudiant.moyenne;
  }
  return total / etudiants.length;
}

void moyenneAlertDialog(BuildContext context, double average) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Moyenne des étudiants'),
        content: Text('La moyenne de la classe est : $average'),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text('OK'),
          ),
        ],
      );
    },
  );
}

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final etudiant = ModalRoute.of(context)!.settings.arguments as Etudiant;
    return Scaffold(
      appBar: AppBar(title: Text('Détails de l\'étudiant')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Nom de l\'étudiant : ${etudiant.nom}',
              style: TextStyle(fontSize: 18),
            ),
            Text(
              'Moyenne : ${etudiant.moyenne}',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
