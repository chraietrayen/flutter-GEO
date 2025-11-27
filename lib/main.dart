import 'package:flutter/material.dart';
import 'pages/welcome_page.dart';
import 'pages/countries_page.dart';
import 'pages/country_detail_page.dart';
import 'pages/about_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Configuration de l'application
      title: 'Atlas Géographique',
      debugShowCheckedModeBanner: false,

      // Thème de l'application
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),

      // Route initiale
      initialRoute: '/',

      // Définition des routes
      routes: {
        '/': (context) => const WelcomePage(),
        '/countries': (context) => const CountriesPage(),
        '/country-detail': (context) => const CountryDetailPage(),
        '/about': (context) => const AboutPage(),
      },
    );
  }
}
