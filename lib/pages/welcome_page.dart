import 'package:flutter/material.dart';

// Page d'accueil avec message de bienvenue
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Atlas Géographique'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Image de bienvenue (globe terrestre)
              Image.asset('assets/images/globe.png', width: 200, height: 200),
              const SizedBox(height: 40),

              // Texte de bienvenue
              const Text(
                'Découvrez les pays du monde',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50),

              // Bouton pour explorer
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/countries');
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 15,
                  ),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                child: const Text('Explorer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
