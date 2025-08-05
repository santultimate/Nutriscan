# NutriScan - Scanner nutritionnel intelligent

Une application Flutter moderne qui permet de scanner les produits alimentaires et d'obtenir des informations nutritionnelles détaillées.

## 🚀 Fonctionnalités

### ✅ Fonctionnalités principales
- **Scanner de code-barres** : Scan rapide des codes-barres des produits
- **Recherche de produits** : Recherche par nom de produit
- **Informations nutritionnelles** : Nutri-Score, NOVA, valeurs nutritionnelles
- **Détection d'allergènes** : Liste complète des allergènes présents
- **Analyse des additifs** : Identification des additifs alimentaires
- **Conseils santé** : Recommandations personnalisées
- **Alternatives saines** : Suggestions de produits plus sains
- **Logo officiel** : Logo 3 Nutri intégré dans toute l'application

### 🎨 Interface utilisateur
- Design moderne et intuitif
- Thème vert pour symboliser la santé
- Animations fluides
- Interface responsive
- Mode sombre/clair

### 📊 Données nutritionnelles
- **Nutri-Score** : Score nutritionnel de A à E
- **NOVA** : Classification du niveau de transformation
- **Valeurs nutritionnelles** : Protéines, glucides, lipides, fibres, etc.
- **Graphiques interactifs** : Visualisation des données nutritionnelles

## 🛠️ Technologies utilisées

- **Flutter** : Framework de développement cross-platform
- **Provider** : Gestion d'état
- **HTTP/Dio** : Appels API
- **Mobile Scanner** : Scanner de code-barres
- **Cached Network Image** : Gestion des images
- **FL Chart** : Graphiques et visualisations
- **OpenFoodFacts API** : Base de données nutritionnelle

## 📱 Installation

### Prérequis
- Flutter SDK (version 3.8.1 ou supérieure)
- Dart SDK
- Android Studio / VS Code
- Un appareil Android/iOS ou émulateur

### Étapes d'installation

1. **Cloner le projet**
   ```bash
   git clone <repository-url>
   cd nutriscan
   ```

2. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

3. **Configurer les permissions**

   **Android** (`android/app/src/main/AndroidManifest.xml`) :
   ```xml
   <uses-permission android:name="android.permission.CAMERA" />
   <uses-permission android:name="android.permission.INTERNET" />
   ```

   **iOS** (`ios/Runner/Info.plist`) :
   ```xml
   <key>NSCameraUsageDescription</key>
   <string>Cette application nécessite l'accès à la caméra pour scanner les codes-barres</string>
   ```

4. **Lancer l'application**
   ```bash
   flutter run
   ```

## 🎯 Utilisation

### Scanner un produit
1. Ouvrir l'application
2. Appuyer sur "Scanner un code-barres"
3. Pointer la caméra vers le code-barres du produit
4. Attendre l'analyse automatique

### Rechercher un produit
1. Utiliser la barre de recherche en haut
2. Taper le nom du produit
3. Sélectionner le produit dans les résultats

### Consulter les informations
- **Onglet principal** : Informations générales et scores
- **Valeurs nutritionnelles** : Détails nutritionnels avec graphiques
- **Allergènes** : Liste des allergènes présents
- **Additifs** : Identification des additifs
- **Conseils santé** : Recommandations personnalisées

## 📊 API utilisées

### OpenFoodFacts
- **Base URL** : `https://world.openfoodfacts.org/api/v0/product`
- **Fonctionnalités** :
  - Recherche par code-barres
  - Recherche par nom
  - Données nutritionnelles complètes
  - Images des produits
  - Informations sur les allergènes et additifs

### Endpoints principaux
- `GET /{barcode}.json` : Informations produit par code-barres
- `GET /cgi/search.pl` : Recherche de produits

## 🏗️ Architecture du projet

```
lib/
├── models/
│   └── product.dart          # Modèle de données produit
├── services/
│   └── api_service.dart      # Service API OpenFoodFacts
├── providers/
│   └── product_provider.dart # Gestion d'état
├── screens/
│   ├── home_screen.dart      # Écran principal
│   └── product_detail_screen.dart # Détails produit
├── widgets/
│   ├── product_card.dart     # Carte produit
│   ├── search_bar.dart       # Barre de recherche
│   ├── scan_options.dart     # Options de scan
│   └── barcode_scanner.dart  # Scanner de code-barres
├── utils/
│   └── constants.dart        # Constantes et styles
└── main.dart                 # Point d'entrée
```

## 🎨 Personnalisation

### Couleurs
Les couleurs sont définies dans `lib/utils/constants.dart` :
- `AppColors.primary` : Vert principal (#4CAF50)
- `AppColors.accent` : Orange accent (#FF9800)
- `AppColors.success` : Vert succès (#4CAF50)
- `AppColors.error` : Rouge erreur (#D32F2F)

### Styles
Les styles de texte sont définis dans `AppTextStyles` :
- `heading1`, `heading2`, `heading3` : Titres
- `body1`, `body2` : Texte principal
- `caption` : Légendes et petits textes

## 🚀 Déploiement

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## 📈 Monétisation

### Stratégies de monétisation
1. **Publicités AdMob** : Bannières et interstitiels
2. **Version premium** : Sans publicités + fonctionnalités avancées
3. **Partenariats** : Marques bio et santé
4. **Données anonymisées** : Insights nutritionnels

### Fonctionnalités premium
- Conseils nutritionnels personnalisés
- Historique des scans
- Export des données
- Comparaison de produits
- Planification de repas

## 🤝 Contribution

1. Fork le projet
2. Créer une branche feature (`git checkout -b feature/AmazingFeature`)
3. Commit les changements (`git commit -m 'Add some AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 📞 Support

Pour toute question ou problème :
- Ouvrir une issue sur GitHub
- Contacter l'équipe de développement

## 🔮 Roadmap

### Version 1.1
- [ ] Mode sombre
- [ ] Historique des scans
- [ ] Favoris
- [ ] Partage de produits

### Version 1.2
- [ ] Reconnaissance d'image (photo de produit)
- [ ] Comparaison de produits
- [ ] Planification de repas
- [ ] Notifications nutritionnelles

### Version 2.0
- [ ] Intelligence artificielle
- [ ] Reconnaissance vocale
- [ ] Intégration avec des applications de fitness
- [ ] Communauté et avis utilisateurs

---

**NutriScan** - Votre compagnon nutritionnel intelligent ! 🥗📱
