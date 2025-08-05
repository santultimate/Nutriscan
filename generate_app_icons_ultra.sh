#!/bin/bash

# Script pour générer les icônes d'application NutriScan
# Utilise l'icône NutriScan ultra-zoomée x15 comme base

echo "🎨 Génération des icônes d'application NutriScan (icône ultra-zoomée x15)..."

# Vérifier si ImageMagick est installé
if ! command -v convert &> /dev/null; then
    echo "❌ ImageMagick n'est pas installé. Installez-le avec : brew install imagemagick"
    exit 1
fi

# Vérifier si l'icône ultra-zoomée existe
if [ ! -f "assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg" ]; then
    echo "❌ L'icône ultra-zoomée assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg n'existe pas"
    echo "💡 Lancez d'abord : ./zoom_logo_ultra.sh"
    exit 1
fi

echo "🔄 Génération des icônes Android..."

# Créer les dossiers mipmap s'ils n'existent pas
mkdir -p android/app/src/main/res/mipmap-hdpi
mkdir -p android/app/src/main/res/mipmap-mdpi
mkdir -p android/app/src/main/res/mipmap-xhdpi
mkdir -p android/app/src/main/res/mipmap-xxhdpi
mkdir -p android/app/src/main/res/mipmap-xxxhdpi

# Android - Générer les différentes tailles avec l'icône ultra-zoomée
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 72x72 android/app/src/main/res/mipmap-hdpi/ic_launcher.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 48x48 android/app/src/main/res/mipmap-mdpi/ic_launcher.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 96x96 android/app/src/main/res/mipmap-xhdpi/ic_launcher.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 144x144 android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 192x192 android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png

# Icônes adaptatives Android
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 108x108 android/app/src/main/res/mipmap-hdpi/ic_launcher_foreground.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 72x72 android/app/src/main/res/mipmap-mdpi/ic_launcher_foreground.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 144x144 android/app/src/main/res/mipmap-xhdpi/ic_launcher_foreground.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 216x216 android/app/src/main/res/mipmap-xxhdpi/ic_launcher_foreground.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 288x288 android/app/src/main/res/mipmap-xxxhdpi/ic_launcher_foreground.png

echo "🔄 Génération des icônes iOS..."

# Créer le dossier Assets.xcassets s'il n'existe pas
mkdir -p ios/Runner/Assets.xcassets/AppIcon.appiconset

# iOS - Générer les différentes tailles
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 20x20 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-20x20@1x.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 40x40 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-20x20@2x.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 60x60 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-20x20@3x.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 29x29 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-29x29@1x.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 58x58 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-29x29@2x.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 87x87 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-29x29@3x.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 40x40 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-40x40@1x.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 80x80 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-40x40@2x.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 120x120 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-40x40@3x.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 120x120 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-60x60@2x.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 180x180 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-60x60@3x.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 76x76 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-76x76@1x.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 152x152 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-76x76@2x.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 167x167 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-83.5x83.5@2x.png
convert assets/icons/zoomed/logo3nutri_ultra_zoomed.jpg -resize 1024x1024 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024@1x.png

# Générer le fichier Contents.json pour iOS
cat > ios/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json << 'EOF'
{
  "images" : [
    {
      "idiom" : "iphone",
      "scale" : "2x",
      "size" : "20x20"
    },
    {
      "idiom" : "iphone",
      "scale" : "3x",
      "size" : "20x20"
    },
    {
      "idiom" : "iphone",
      "scale" : "2x",
      "size" : "29x29"
    },
    {
      "idiom" : "iphone",
      "scale" : "3x",
      "size" : "29x29"
    },
    {
      "idiom" : "iphone",
      "scale" : "2x",
      "size" : "40x40"
    },
    {
      "idiom" : "iphone",
      "scale" : "3x",
      "size" : "40x40"
    },
    {
      "idiom" : "iphone",
      "scale" : "2x",
      "size" : "60x60"
    },
    {
      "idiom" : "iphone",
      "scale" : "3x",
      "size" : "60x60"
    },
    {
      "idiom" : "ipad",
      "scale" : "1x",
      "size" : "20x20"
    },
    {
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "20x20"
    },
    {
      "idiom" : "ipad",
      "scale" : "1x",
      "size" : "29x29"
    },
    {
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "29x29"
    },
    {
      "idiom" : "ipad",
      "scale" : "1x",
      "size" : "40x40"
    },
    {
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "40x40"
    },
    {
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "76x76"
    },
    {
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "83.5x83.5"
    },
    {
      "idiom" : "ios-marketing",
      "scale" : "1x",
      "size" : "1024x1024"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
EOF

echo "✅ Icônes d'application générées avec succès !"
echo ""
echo "📱 Icônes Android créées dans :"
echo "   - android/app/src/main/res/mipmap-*/"
echo ""
echo "🍎 Icônes iOS créées dans :"
echo "   - ios/Runner/Assets.xcassets/AppIcon.appiconset/"
echo ""
echo "🎯 Prochaines étapes :"
echo "1. Nettoyer et reconstruire : flutter clean && flutter pub get"
echo "2. Tester l'application : flutter run"
echo ""
echo "✨ L'icône NutriScan est maintenant ultra-zoomée x15 et parfaitement visible !" 