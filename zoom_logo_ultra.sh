#!/bin/bash

# Script pour zoomer ultra l'icône NutriScan x15
# Crée une version ultra-zoomée de l'icône pour une visibilité maximale

echo "🔍 Zoom ultra de l'icône NutriScan x15 (visibilité maximale)..."

# Vérifier si ImageMagick est installé
if ! command -v convert &> /dev/null; then
    echo "❌ ImageMagick n'est pas installé. Installez-le avec : brew install imagemagick"
    exit 1
fi

# Vérifier si le logo source existe
if [ ! -f "assets/icons/logo3nutri.jpg" ]; then
    echo "❌ Le logo source assets/icons/logo3nutri.jpg n'existe pas"
    exit 1
fi

# Créer le dossier zoomed s'il n'existe pas
mkdir -p assets/icons/zoomed

echo "🔍 Création de la version ultra-zoomée de l'icône..."

# Zoomer l'icône x15 en utilisant un crop intelligent
# On va d'abord agrandir l'image, puis recadrer le centre
convert assets/icons/logo3nutri.jpg \
  -resize 1500% \
  -gravity center \
  -crop 100%x100%+0+0 \
  assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg

echo "✅ Icône ultra-zoomée créée: assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg"

# Afficher les informations sur le fichier créé
echo ""
echo "📊 Informations sur l'icône ultra-zoomée :"
ls -lh assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg

echo ""
echo "🎯 Prochaines étapes :"
echo "1. Lancer le script de génération des icônes : ./generate_app_icons_ultra.sh"
echo "2. Tester l'application : flutter run"
echo ""
echo "✨ L'icône NutriScan est maintenant ultra-zoomée x15 pour une visibilité maximale !" 