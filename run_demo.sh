#!/bin/bash

echo "🚀 Lancement de NutriScan - Scanner nutritionnel intelligent"
echo "=========================================================="
echo ""

# Vérifier si Flutter est installé
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter n'est pas installé. Veuillez installer Flutter d'abord."
    exit 1
fi

echo "✅ Flutter détecté"
echo "📦 Installation des dépendances..."
flutter pub get

echo ""
echo "🔍 Vérification du code..."
flutter analyze

echo ""
echo "📱 Lancement de l'application..."
echo "L'application va s'ouvrir dans quelques secondes..."
echo ""
echo "Fonctionnalités disponibles :"
echo "- 📊 Démo avec données d'exemple"
echo "- 🔍 Recherche de produits"
echo "- 📊 Affichage des scores nutritionnels"
echo "- ⚠️  Détection d'allergènes"
echo "- 💡 Conseils santé"
echo ""
echo "Pour arrêter l'application, appuyez sur Ctrl+C"
echo ""

flutter run --debug 