#!/bin/bash

# Script pour générer les icônes d'application NutriScan
# Utilise le Logo 3 Nutri zoomé x5 comme base

echo "🎨 Génération des icônes d'application NutriScan (logo zoomé x5)..."

# Vérifier si ImageMagick est installé
if ! command -v convert &> /dev/null; then
    echo "❌ ImageMagick n'est pas installé. Installez-le avec:"
    echo "   brew install imagemagick (macOS)"
    echo "   sudo apt-get install imagemagick (Ubuntu)"
    exit 1
fi

# Vérifier si le logo zoomé existe
if [ ! -f "assets/icons/zoomed/logo3nutri_zoomed.jpg" ]; then
    echo "❌ Logo zoomé non trouvé: assets/icons/zoomed/logo3nutri_zoomed.jpg"
    echo "   Exécutez d'abord: ./zoom_logo.sh"
    exit 1
fi

# Créer les dossiers de destination
echo "📁 Création des dossiers de destination..."

# Android
mkdir -p android/app/src/main/res/mipmap-hdpi
mkdir -p android/app/src/main/res/mipmap-mdpi
mkdir -p android/app/src/main/res/mipmap-xhdpi
mkdir -p android/app/src/main/res/mipmap-xxhdpi
mkdir -p android/app/src/main/res/mipmap-xxxhdpi

# iOS
mkdir -p ios/Runner/Assets.xcassets/AppIcon.appiconset

echo "🔄 Génération des icônes Android..."

# Android - Générer les différentes tailles avec le logo zoomé
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 72x72 android/app/src/main/res/mipmap-hdpi/ic_launcher.png
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 48x48 android/app/src/main/res/mipmap-mdpi/ic_launcher.png
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 96x96 android/app/src/main/res/mipmap-xhdpi/ic_launcher.png
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 144x144 android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 192x192 android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png

# Icônes rondes pour Android
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 72x72 -background transparent -gravity center -extent 72x72 android/app/src/main/res/mipmap-hdpi/ic_launcher_round.png
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 48x48 -background transparent -gravity center -extent 48x48 android/app/src/main/res/mipmap-mdpi/ic_launcher_round.png
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 96x96 -background transparent -gravity center -extent 96x96 android/app/src/main/res/mipmap-xhdpi/ic_launcher_round.png
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 144x144 -background transparent -gravity center -extent 144x144 android/app/src/main/res/mipmap-xxhdpi/ic_launcher_round.png
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 192x192 -background transparent -gravity center -extent 192x192 android/app/src/main/res/mipmap-xxxhdpi/ic_launcher_round.png

echo "🍎 Génération des icônes iOS..."

# iOS - Générer les différentes tailles avec le logo zoomé
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 20x20 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-20x20@1x.png
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 40x40 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-20x20@2x.png
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 60x60 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-20x20@3x.png

convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 29x29 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-29x29@1x.png
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 58x58 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-29x29@2x.png
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 87x87 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-29x29@3x.png

convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 40x40 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-40x40@1x.png
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 80x80 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-40x40@2x.png
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 120x120 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-40x40@3x.png

convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 120x120 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-60x60@2x.png
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 180x180 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-60x60@3x.png

convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 76x76 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-76x76@1x.png
convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 152x152 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-76x76@2x.png

convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 167x167 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-83.5x83.5@2x.png

convert assets/icons/zoomed/logo3nutri_zoomed.jpg -resize 1024x1024 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024@1x.png

echo "📝 Création du fichier Contents.json pour iOS..."

# Créer le fichier Contents.json pour iOS
cat > ios/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json << 'EOF'
{
  "images" : [
    {
      "filename" : "Icon-App-20x20@1x.png",
      "idiom" : "iphone",
      "scale" : "1x",
      "size" : "20x20"
    },
    {
      "filename" : "Icon-App-20x20@2x.png",
      "idiom" : "iphone",
      "scale" : "2x",
      "size" : "20x20"
    },
    {
      "filename" : "Icon-App-20x20@3x.png",
      "idiom" : "iphone",
      "scale" : "3x",
      "size" : "20x20"
    },
    {
      "filename" : "Icon-App-29x29@1x.png",
      "idiom" : "iphone",
      "scale" : "1x",
      "size" : "29x29"
    },
    {
      "filename" : "Icon-App-29x29@2x.png",
      "idiom" : "iphone",
      "scale" : "2x",
      "size" : "29x29"
    },
    {
      "filename" : "Icon-App-29x29@3x.png",
      "idiom" : "iphone",
      "scale" : "3x",
      "size" : "29x29"
    },
    {
      "filename" : "Icon-App-40x40@1x.png",
      "idiom" : "iphone",
      "scale" : "1x",
      "size" : "40x40"
    },
    {
      "filename" : "Icon-App-40x40@2x.png",
      "idiom" : "iphone",
      "scale" : "2x",
      "size" : "40x40"
    },
    {
      "filename" : "Icon-App-40x40@3x.png",
      "idiom" : "iphone",
      "scale" : "3x",
      "size" : "40x40"
    },
    {
      "filename" : "Icon-App-60x60@2x.png",
      "idiom" : "iphone",
      "scale" : "2x",
      "size" : "60x60"
    },
    {
      "filename" : "Icon-App-60x60@3x.png",
      "idiom" : "iphone",
      "scale" : "3x",
      "size" : "60x60"
    },
    {
      "filename" : "Icon-App-20x20@1x.png",
      "idiom" : "ipad",
      "scale" : "1x",
      "size" : "20x20"
    },
    {
      "filename" : "Icon-App-20x20@2x.png",
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "20x20"
    },
    {
      "filename" : "Icon-App-29x29@1x.png",
      "idiom" : "ipad",
      "scale" : "1x",
      "size" : "29x29"
    },
    {
      "filename" : "Icon-App-29x29@2x.png",
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "29x29"
    },
    {
      "filename" : "Icon-App-40x40@1x.png",
      "idiom" : "ipad",
      "scale" : "1x",
      "size" : "40x40"
    },
    {
      "filename" : "Icon-App-40x40@2x.png",
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "40x40"
    },
    {
      "filename" : "Icon-App-76x76@1x.png",
      "idiom" : "ipad",
      "scale" : "1x",
      "size" : "76x76"
    },
    {
      "filename" : "Icon-App-76x76@2x.png",
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "76x76"
    },
    {
      "filename" : "Icon-App-83.5x83.5@2x.png",
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "83.5x83.5"
    },
    {
      "filename" : "Icon-App-1024x1024@1x.png",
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

echo "✅ Icônes générées avec succès (logo zoomé x5) !"
echo ""
echo "📱 Icônes Android créées dans:"
echo "   android/app/src/main/res/mipmap-*/"
echo ""
echo "🍎 Icônes iOS créées dans:"
echo "   ios/Runner/Assets.xcassets/AppIcon.appiconset/"
echo ""
echo "🎨 Le Logo 3 Nutri zoomé x5 est maintenant l'icône officielle de NutriScan !"
echo "   L'icône sera beaucoup plus visible sur l'écran d'accueil !" 