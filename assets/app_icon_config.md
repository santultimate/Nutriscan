# Configuration de l'icône de l'application NutriScan

## Logo officiel sélectionné
- **Nom** : Logo 3 Nutri
- **Fichier** : `assets/icons/logo3nutri.jpg`
- **Description** : Style minimaliste et épuré
- **Statut** : ✅ Logo officiel de l'application

## Utilisation dans l'application

### Widgets créés
1. **AppLogoWidget** - Logo seul avec options de personnalisation
2. **AppLogoWithText** - Logo avec texte et tagline

### Écrans utilisant le logo
- ✅ DemoScreen - Logo principal
- ✅ HomeScreen - Logo dans l'app bar
- ✅ LogoSelectionScreen - Logo 3 sélectionné par défaut

## Configuration pour les stores

### Android
- Placer le logo dans `android/app/src/main/res/`
- Tailles requises : 48x48, 72x72, 96x96, 144x144, 192x192

### iOS
- Placer le logo dans `ios/Runner/Assets.xcassets/AppIcon.appiconset/`
- Tailles requises : 20x20, 29x29, 40x40, 60x60, 76x76, 83.5x83.5, 1024x1024

## Instructions pour générer les icônes

1. Utiliser le logo `logo3nutri.jpg` comme base
2. Exécuter le script `./generate_app_icons.sh`
3. Les icônes sont automatiquement générées dans les bons dossiers
4. Tester sur différents appareils

### Script de génération automatique

Le script `generate_app_icons.sh` génère automatiquement :
- **Android** : icônes dans `android/app/src/main/res/mipmap-*/`
- **iOS** : icônes dans `ios/Runner/Assets.xcassets/AppIcon.appiconset/`
- **Fichier Contents.json** : configuration iOS automatique

### Prérequis
- ImageMagick installé (`brew install imagemagick`)
- Logo source : `assets/icons/logo3nutri.jpg`

## Avantages du Logo 3
- ✅ Design minimaliste et moderne
- ✅ Reconnaissable même en petit format
- ✅ S'harmonise avec le thème vert de l'app
- ✅ Transmet l'idée de santé et technologie
- ✅ Facilement adaptable pour différentes tailles 