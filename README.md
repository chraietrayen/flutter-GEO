Atlas Géographique - Rayen

Une application mobile Flutter présentant un atlas géographique interactif permettant de consulter les informations de différents pays du monde.

📱 Description

Atlas Géographique est une application mobile développée avec Flutter qui permet de découvrir les informations géographiques de 9 pays du monde. L'application offre une interface intuitive pour explorer les pays, leurs drapeaux, capitales, populations, superficies et langues officielles.

✨ Fonctionnalités

Page d'Accueil : Message de bienvenue avec navigation vers la liste des pays

Liste des Pays : Affichage de tous les pays avec leurs drapeaux en miniature

Détails du Pays : Informations complètes pour chaque pays incluant :

Drapeau en grand format

Capitale

Population

Superficie

Langue officielle

Menu Drawer : Navigation facile entre les différentes sections

Page À Propos : Informations sur l'application

📸 Captures d’Écran

Voici quelques aperçus de l’application pour mieux visualiser l’expérience utilisateur :

🏠 Page d’Accueil
<img width="431" height="831" alt="1" src="https://github.com/user-attachments/assets/ecd71596-ca84-4fe7-8b39-3a9010580584" />
🌍 Liste des Pays
<img width="401" height="813" alt="Screenshot 2025-11-27 110132" src="https://github.com/user-attachments/assets/6c0da615-fe3d-4a0c-a8af-570cfe14c88a" />
📄 Détails d’un Pays
<img width="426" height="817" alt="Screenshot 2025-11-27 110146" src="https://github.com/user-attachments/assets/6a4a74bc-1186-45b9-9031-7b7a6a996895" />
📜 Menu Drawer
<img width="406" height="798" alt="image" src="https://github.com/user-attachments/assets/25dfd82c-b493-4dae-b44d-d0fd8bf07e8e" />

🏗️ Structure du Projet
atlas_geo_rayen/
├── lib/
│   ├── data/
│   │   └── countries_data.dart
│   ├── models/
│   │   └── country.dart
│   ├── pages/
│   │   ├── welcome_page.dart
│   │   ├── countries_page.dart
│   │   ├── country_detail_page.dart
│   │   └── about_page.dart
│   └── main.dart
├── assets/
│   ├── images/
│   └── screens/          # Captures d'écran (ajout conseillé)
└── pubspec.yaml

🌍 Pays Inclus

France – Paris

Tunisie – Tunis

Brésil – Brasília

Italie – Rome

Canada – Ottawa

Australie – Canberra

Allemagne – Berlin

Espagne – Madrid

Afrique du Sud – Pretoria

🚀 Installation
Prérequis

Flutter SDK (3.9.2 ou +)

Dart SDK

Un émulateur ou un smartphone

Étapes
git clone <votre-repository-url>
cd atlas_geo_rayen
flutter pub get
flutter run

📝 Code Propre et Simple
Modèle Country
class Country {
  final String nom;
  final String capitale;
  final String population;
  final String superficie;
  final String langues;
  final String flagUrl;
}

Routes nommées

/ – Accueil

/countries – Liste

/country-detail – Détails

/about – À propos

🎨 Design

Material Design 3

Thème bleu global

Drawer ergonomique

Support des écrans variés

📚 Concepts Flutter Utilisés

StatelessWidget

Navigator

Routes

ListView.builder

Drawer

Card / ListTile

NetworkImage

Dialog

🔧 Technologies

Flutter

Dart

Version : 1.0.0

Drapeaux : countryflags.com

👨‍💻 Développement

Projet réalisé pour l’examen de Développement Mobile Cross-Plateforme.
Enseignant : Wahid Hamdi

📄 Licence

Projet éducatif – 2025

Développé avec ❤️ en Flutter
