# 🍎 NutriScan - Scanner Nutritionnel Intelligent

[![Flutter](https://img.shields.io/badge/Flutter-3.19.0-blue.svg)](https://flutter.dev/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-orange.svg)](https://flutter.dev/)

## 📱 Description

NutriScan est une application mobile Flutter innovante qui transforme votre smartphone en scanner nutritionnel intelligent. Scannez les codes-barres ou prenez des photos de vos produits alimentaires pour obtenir instantanément des informations nutritionnelles détaillées.

## ✨ Fonctionnalités

### 🔍 **Scan Intelligent**
- **Scanner de codes-barres** : Reconnaissance rapide et précise
- **Scanner de photos** : Analyse d'images de produits
- **Base de données OpenFoodFacts** : Informations nutritionnelles fiables

### 📊 **Informations Nutritionnelles**
- **Nutri-Score** : Évaluation nutritionnelle simplifiée
- **NOVA** : Classification des aliments ultra-transformés
- **Composition détaillée** : Calories, protéines, glucides, lipides
- **Allergènes** : Alertes de sécurité
- **Additifs** : Identification des ingrédients controversés

### 🎯 **Fonctionnalités Avancées**
- **Historique de scan** : Suivi de vos produits scannés
- **Favoris** : Sauvegarde de vos produits préférés
- **Statistiques personnelles** : Analyse de vos habitudes alimentaires
- **Conseils santé** : Recommandations personnalisées
- **Alternatives saines** : Suggestions de produits équivalents

## 🚀 Installation

### Prérequis
- Flutter 3.19.0 ou supérieur
- Dart 3.3.0 ou supérieur
- Android Studio / Xcode
- ImageMagick (pour la génération d'icônes)

### Installation
```bash
# Cloner le repository
git clone https://github.com/votre-username/nutriscan.git
cd nutriscan

# Installer les dépendances
flutter pub get

# Lancer l'application
flutter run
```

### Génération des icônes
```bash
# Zoomer l'icône (x15)
./zoom_logo_ultra.sh

# Générer toutes les tailles
./generate_app_icons_ultra.sh
```

## 🏗️ Architecture

### Structure du projet
```
lib/
├── models/          # Modèles de données
├── services/        # Services API et logique métier
├── providers/       # Gestion d'état (Provider)
├── screens/         # Écrans de l'application
├── widgets/         # Widgets réutilisables
└── utils/           # Utilitaires et constantes
```

### Technologies utilisées
- **Flutter** : Framework de développement cross-platform
- **Provider** : Gestion d'état
- **HTTP/Dio** : Appels API
- **Mobile Scanner** : Scanner de codes-barres
- **Image Picker** : Sélection de photos
- **Shared Preferences** : Stockage local
- **FL Chart** : Graphiques et visualisations

## 📱 Captures d'écran

[Insérer des captures d'écran de l'application ici]

## 🔧 Configuration

### Variables d'environnement
Créez un fichier `.env` à la racine du projet :
```env
OPENFOODFACTS_API_URL=https://world.openfoodfacts.org/api/v0
```

### Permissions requises
- **Caméra** : Pour scanner les codes-barres et prendre des photos
- **Stockage** : Pour sauvegarder l'historique localement

## 🧪 Tests

```bash
# Tests unitaires
flutter test

# Tests d'intégration
flutter test integration_test/
```

## 📦 Build

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## 🤝 Contribution

Les contributions sont les bienvenues ! Voici comment contribuer :

1. **Fork** le projet
2. **Créez** une branche pour votre fonctionnalité (`git checkout -b feature/AmazingFeature`)
3. **Commitez** vos changements (`git commit -m 'Add some AmazingFeature'`)
4. **Poussez** vers la branche (`git push origin feature/AmazingFeature`)
5. **Ouvrez** une Pull Request

### Guidelines de contribution
- Respectez les conventions de code Flutter
- Ajoutez des tests pour les nouvelles fonctionnalités
- Mettez à jour la documentation si nécessaire
- Suivez le style de commit conventionnel

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier [LICENSE](LICENSE) pour plus de détails.

## 🔒 Confidentialité

- [Politique de Confidentialité](PRIVACY_POLICY.md)
- [Conditions d'Utilisation](TERMS_OF_SERVICE.md)

## 📞 Support

- **Email** : support@nutriscan.app
- **Site web** : https://nutriscan.app
- **Issues** : [GitHub Issues](https://github.com/votre-username/nutriscan/issues)

## 🙏 Remerciements

- **OpenFoodFacts** : Base de données nutritionnelle
- **Flutter Team** : Framework de développement
- **Communauté Flutter** : Packages et support

## 📈 Roadmap

- [ ] Mode sombre
- [ ] Reconnaissance d'image IA
- [ ] Synchronisation cloud
- [ ] Mode hors ligne
- [ ] Widgets personnalisés
- [ ] Intégration AdMob
- [ ] Version premium

---

**Développé avec ❤️ par [Votre Nom]**

[![GitHub stars](https://img.shields.io/github/stars/votre-username/nutriscan.svg?style=social&label=Star)](https://github.com/votre-username/nutriscan)
[![GitHub forks](https://img.shields.io/github/forks/votre-username/nutriscan.svg?style=social&label=Fork)](https://github.com/votre-username/nutriscan/fork) 