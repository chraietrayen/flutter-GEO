import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/countries_data.dart';
import '../models/country.dart';

// Page principale avec la liste des pays
class CountriesPage extends StatelessWidget {
  const CountriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Liste des Pays'), centerTitle: true),

      // Menu latéral (Drawer)
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // En-tête du drawer
            DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).primaryColor),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.public, size: 80, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'Atlas Géographique',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Option Accueil
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Accueil'),
              onTap: () {
                Navigator.pop(context); // Fermer le drawer
                Navigator.pushReplacementNamed(context, '/');
              },
            ),

            // Option À propos
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('À propos'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/about');
              },
            ),

            const Divider(),

            // Option Quitter
            ListTile(
              leading: const Icon(Icons.exit_to_app),
              title: const Text('Quitter'),
              onTap: () {
                // Afficher un dialogue de confirmation
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Quitter'),
                    content: const Text(
                      'Voulez-vous vraiment quitter l\'application ?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Annuler'),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context); // Ferme le dialogue
                          Navigator.pop(context); // Ferme le drawer
                          SystemNavigator.pop(); // Quitte l'app (mobile seulement)
                        },
                        child: const Text('Quitter'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),

      // Liste des pays
      body: ListView.builder(
        itemCount: countriesList.length,
        itemBuilder: (context, index) {
          final Country country = countriesList[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              // Drapeau en miniature
              leading: CircleAvatar(
                backgroundImage: AssetImage(country.flagUrl),
                backgroundColor: Colors.grey[200],
              ),

              // Nom du pays
              title: Text(
                country.nom,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              // Capitale
              subtitle: Text(country.capitale),

              // Flèche pour indiquer que c'est cliquable
              trailing: const Icon(Icons.arrow_forward_ios),

              // Navigation vers la page de détails
              onTap: () {
                Navigator.pushNamed(
                  context,
                  '/country-detail',
                  arguments: country,
                );
              },
            ),
          );
        },
      ),
    );
  }
}
