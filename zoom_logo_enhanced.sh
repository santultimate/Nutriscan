#!/bin/bash

# Script pour zoomer le logo NutriScan x8 (amélioré)
# Crée une version très zoomée du logo pour une visibilité maximale

echo "🔍 Zoom du logo NutriScan x8 (visibilité maximale)..."

# Vérifier si ImageMagick est installé
if ! command -v convert &> /dev/null; then
    echo "❌ ImageMagick n'est pas installé. Installez-le avec:"
    echo "   brew install imagemagick (macOS)"
    echo "   sudo apt-get install imagemagick (Ubuntu)"
    exit 1
fi

# Vérifier si le logo source existe
if [ ! -f "assets/icons/logo3nutri.jpg" ]; then
    echo "❌ Logo source non trouvé: assets/icons/logo3nutri.jpg"
    exit 1
fi

# Créer le dossier de destination s'il n'existe pas
mkdir -p assets/icons/zoomed

echo "🔍 Création de la version très zoomée du logo..."

# Zoomer le logo x8 en utilisant un crop intelligent
# On va d'abord agrandir l'image, puis recadrer le centre
convert assets/icons/logo3nutri.jpg \
  -resize 800% \
  -gravity center \
  -crop 100%x100%+0+0 \
  assets/icons/zoomed/logo3nutri_zoomed.jpg

echo "✅ Logo très zoomé créé: assets/icons/zoomed/logo3nutri_zoomed.jpg"

# Afficher les informations sur les images
echo ""
echo "📊 Informations sur les images:"
echo "   Logo original:"
identify assets/icons/logo3nutri.jpg
echo "   Logo très zoomé:"
identify assets/icons/zoomed/logo3nutri_zoomed.jpg

echo ""
echo "🎨 Le logo très zoomé est prêt pour la génération des icônes !"
echo "   Utilisez maintenant: ./generate_app_icons_zoomed.sh"
echo ""
echo "💡 Zoom x8 = Visibilité maximale sur tous les écrans !" 