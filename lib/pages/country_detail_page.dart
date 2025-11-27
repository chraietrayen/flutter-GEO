import 'package:flutter/material.dart';
import '../models/country.dart';

// Page de détails d'un pays
class CountryDetailPage extends StatelessWidget {
  const CountryDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Récupérer les données du pays passées en argument
    final Country country =
        ModalRoute.of(context)!.settings.arguments as Country;

    return Scaffold(
      appBar: AppBar(title: Text(country.nom), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Drapeau en grand format
            Container(
              height: 200,
              decoration: BoxDecoration(color: Colors.grey[200]),
              child: Image.asset(
                country.flagUrl,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(child: Icon(Icons.flag, size: 100));
                },
              ),
            ),

            const SizedBox(height: 20),

            // Informations du pays
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  // Nom du pays
                  Text(
                    country.nom,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 30),

                  // Carte d'information - Capitale
                  _buildInfoCard(
                    icon: Icons.location_city,
                    label: 'Capitale',
                    value: country.capitale,
                  ),

                  const SizedBox(height: 15),

                  // Carte d'information - Population
                  _buildInfoCard(
                    icon: Icons.people,
                    label: 'Population',
                    value: '${country.population} d\'habitants',
                  ),

                  const SizedBox(height: 15),

                  // Carte d'information - Superficie
                  _buildInfoCard(
                    icon: Icons.map,
                    label: 'Superficie',
                    value: country.superficie,
                  ),

                  const SizedBox(height: 15),

                  // Carte d'information - Langue
                  _buildInfoCard(
                    icon: Icons.language,
                    label: 'Langue officielle',
                    value: country.langues,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget pour créer une carte d'information
  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, size: 40, color: Colors.blue[700]),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
