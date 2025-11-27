# Atlas Géographique - Rayen

Une application mobile Flutter présentant un atlas géographique interactif permettant de consulter les informations de différents pays du monde.

## 📱 Description

Atlas Géographique est une application mobile développée avec Flutter qui permet de découvrir les informations géographiques de 9 pays du monde. L'application offre une interface intuitive pour explorer les pays, leurs drapeaux, capitales, populations, superficies et langues officielles.

## ✨ Fonctionnalités

- **Page d'Accueil** : Message de bienvenue avec navigation vers la liste des pays
- **Liste des Pays** : Affichage de tous les pays avec leurs drapeaux en miniature
- **Détails du Pays** : Informations complètes pour chaque pays incluant :
  - Drapeau en grand format
  - Capitale
  - Population
  - Superficie
  - Langue officielle
- **Menu Drawer** : Navigation facile entre les différentes sections
- **Page À Propos** : Informations sur l'application

## 🏗️ Structure du Projet

```
atlas_geo_rayen/
├── lib/
│   ├── data/
│   │   └── countries_data.dart    # Données des pays
│   ├── models/
│   │   └── country.dart           # Modèle de données Country
│   ├── pages/
│   │   ├── welcome_page.dart      # Page d'accueil
│   │   ├── countries_page.dart    # Liste des pays
│   │   ├── country_detail_page.dart # Détails d'un pays
│   │   └── about_page.dart        # Page à propos
│   └── main.dart                  # Point d'entrée de l'application
├── assets/
│   └── images/                    # Images de l'application
└── pubspec.yaml                   # Configuration du projet
```

## 🌍 Pays Inclus

1. **France** - Paris
2. **Tunisie** - Tunis
3. **Brésil** - Brasília
4. **Italie** - Rome
5. **Canada** - Ottawa
6. **Australie** - Canberra
7. **Allemagne** - Berlin
8. **Espagne** - Madrid
9. **Afrique du Sud** - Pretoria

## 🚀 Installation

### Prérequis
- Flutter SDK (version 3.9.2 ou supérieure)
- Dart SDK
- Un émulateur Android/iOS ou un appareil physique

### Étapes d'installation

1. **Cloner le repository**
```bash
git clone <votre-repository-url>
cd atlas_geo_rayen
```

2. **Installer les dépendances**
```bash
flutter pub get
```

3. **Lancer l'application**
```bash
flutter run
```

## 📝 Code Propre et Simple

Le code a été écrit de manière claire et simple pour faciliter la compréhension :

### Structure du Modèle de Données
```dart
class Country {
  final String nom;
  final String capitale;
  final String population;
  final String superficie;
  final String langues;
  final String flagUrl;
}
```

### Navigation Simple
L'application utilise des routes nommées pour une navigation claire :
- `/` : Page d'accueil
- `/countries` : Liste des pays
- `/country-detail` : Détails d'un pays
- `/about` : Page à propos

### Widgets Réutilisables
Chaque page est un widget indépendant et facilement modifiable.

## 🎨 Design

- **Material Design 3** : Interface moderne et cohérente
- **Thème Bleu** : Couleur principale rappelant l'océan et le globe terrestre
- **Interface Intuitive** : Navigation facile avec AppBar et Drawer
- **Responsive** : S'adapte aux différentes tailles d'écran

## 📚 Concepts Flutter Utilisés

- **StatelessWidget** : Pour les pages qui n'ont pas d'état à gérer
- **Navigator** : Pour la navigation entre les pages
- **Routes nommées** : Pour une navigation organisée
- **ListView.builder** : Pour afficher la liste des pays efficacement
- **Drawer** : Pour le menu latéral
- **Card et ListTile** : Pour l'affichage des éléments de liste
- **NetworkImage** : Pour charger les drapeaux depuis Internet
- **Dialog** : Pour la confirmation de sortie

## 🔧 Technologies

- **Framework** : Flutter
- **Langage** : Dart
- **Version** : 1.0.0
- **Drapeaux** : countryflags.com

## 👨‍💻 Développement

Projet développé dans le cadre de l'examen pratique de Développement Mobile Cross-Plateforme.

**Enseignant** : Wahid Hamdi

## 📄 Licence

Projet éducatif - 2025

---

Développé avec ❤️ en Flutter
