#!/bin/bash

echo "🧹 Nettoyage et optimisation de NutriScan..."

# Nettoyer le cache Flutter
echo "📦 Nettoyage du cache Flutter..."
flutter clean

# Supprimer les fichiers de build
echo "🗑️ Suppression des fichiers de build..."
rm -rf build/
rm -rf .dart_tool/
rm -rf .flutter-plugins
rm -rf .flutter-plugins-dependencies

# Récupérer les dépendances
echo "📥 Récupération des dépendances..."
flutter pub get

# Analyser le code
echo "🔍 Analyse du code..."
flutter analyze

# Vérifier la configuration Android
echo "🤖 Vérification de la configuration Android..."
cd android
./gradlew clean
cd ..

# Optimiser les assets
echo "🎨 Optimisation des assets..."
flutter build apk --debug

echo "✅ Nettoyage et optimisation terminés !"
echo ""
echo "📱 L'application est maintenant optimisée et prête pour les tests."
echo "🚀 Vous pouvez maintenant lancer : flutter run" 