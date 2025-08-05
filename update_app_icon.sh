#!/bin/bash

# Script pour mettre à jour l'icône de l'application NutriScan
# Utilise la nouvelle icône avec la pomme stylisée

echo "🍎 Mise à jour de l'icône NutriScan..."

# Vérifier si ImageMagick est installé
if ! command -v convert &> /dev/null; then
    echo "❌ ImageMagick n'est pas installé. Installez-le avec:"
    echo "   brew install imagemagick (macOS)"
    echo "   sudo apt-get install imagemagick (Ubuntu)"
    exit 1
fi

# Vérifier si la nouvelle icône existe
if [ ! -f "assets/icons/new_icon.png" ]; then
    echo "❌ Nouvelle icône non trouvée: assets/icons/new_icon.png"
    echo "   Veuillez placer la nouvelle icône dans ce fichier"
    exit 1
fi

echo "🔄 Traitement de la nouvelle icône..."

# Créer une version carrée de l'icône si nécessaire
convert assets/icons/new_icon.png \
  -resize 1024x1024 \
  -gravity center \
  -background transparent \
  -extent 1024x1024 \
  assets/icons/logo3nutri_new.png

echo "✅ Nouvelle icône traitée: assets/icons/logo3nutri_new.png"

# Remplacer l'ancienne icône
echo "🔄 Remplacement de l'ancienne icône..."
mv assets/icons/logo3nutri.jpg assets/icons/logo3nutri_old.jpg
mv assets/icons/logo3nutri_new.png assets/icons/logo3nutri.jpg

echo "✅ Ancienne icône sauvegardée: assets/icons/logo3nutri_old.jpg"
echo "✅ Nouvelle icône installée: assets/icons/logo3nutri.jpg"

# Nettoyer le dossier zoomed
echo "🧹 Nettoyage des anciennes versions zoomées..."
rm -rf assets/icons/zoomed/

# Régénérer le logo zoomé
echo "🔍 Régénération du logo zoomé..."
./zoom_logo.sh

# Régénérer les icônes d'application
echo "🎨 Régénération des icônes d'application..."
./generate_app_icons_zoomed.sh

echo ""
echo "🎉 Icône NutriScan mise à jour avec succès !"
echo ""
echo "📱 La nouvelle icône avec la pomme stylisée est maintenant active"
echo "🍎 L'icône sera visible après le prochain build de l'application"
echo ""
echo "🚀 Pour tester: flutter clean && flutter pub get && flutter run" 