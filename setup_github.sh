#!/bin/bash

# Script pour configurer le dépôt GitHub pour NutriScan
# Ce script vous guide pour créer le dépôt sur GitHub

echo "🚀 Configuration GitHub pour NutriScan"
echo "======================================"
echo ""

# Vérifier si git est configuré
if ! git config --global user.name > /dev/null 2>&1; then
    echo "❌ Git n'est pas configuré. Veuillez configurer votre nom et email :"
    echo "   git config --global user.name \"Votre Nom\""
    echo "   git config --global user.email \"votre.email@example.com\""
    echo ""
    read -p "Appuyez sur Entrée pour continuer après avoir configuré Git..."
fi

echo "📋 Étapes pour créer le dépôt GitHub :"
echo ""
echo "1. 🌐 Allez sur https://github.com"
echo "2. 🔑 Connectez-vous à votre compte"
echo "3. ➕ Cliquez sur 'New repository'"
echo "4. 📝 Remplissez les informations :"
echo "   - Repository name: nutriscan"
echo "   - Description: Scanner nutritionnel intelligent Flutter"
echo "   - Public ou Private (selon votre choix)"
echo "   - ✅ Ne pas initialiser avec README (nous l'avons déjà)"
echo "5. 🎯 Cliquez sur 'Create repository'"
echo ""

read -p "Avez-vous créé le dépôt GitHub ? (y/n): " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🔗 Configuration du remote GitHub..."
    echo ""
    echo "Entrez l'URL de votre dépôt GitHub :"
    echo "Exemple: https://github.com/votre-username/nutriscan.git"
    read -p "URL du dépôt: " repo_url
    
    if [ -n "$repo_url" ]; then
        # Ajouter le remote
        git remote add origin "$repo_url"
        
        # Pousser vers GitHub
        echo "📤 Poussage vers GitHub..."
        git branch -M main
        git push -u origin main
        
        echo ""
        echo "✅ Dépôt GitHub configuré avec succès !"
        echo ""
        echo "🔗 Votre dépôt est disponible sur : $repo_url"
        echo ""
        echo "📋 Prochaines étapes :"
        echo "1. Vérifiez que tous les fichiers sont bien présents sur GitHub"
        echo "2. Personnalisez le README_GITHUB.md avec vos informations"
        echo "3. Activez GitHub Pages si vous voulez héberger les pages légales"
        echo "4. Configurez les GitHub Actions si nécessaire"
        echo ""
        echo "🎉 NutriScan est maintenant sur GitHub !"
    else
        echo "❌ URL non fournie. Configuration annulée."
    fi
else
    echo "⏸️ Configuration annulée. Vous pouvez relancer ce script plus tard."
fi

echo ""
echo "📚 Documentation créée :"
echo "- README_GITHUB.md : README professionnel pour GitHub"
echo "- PRIVACY_POLICY.md : Politique de confidentialité"
echo "- TERMS_OF_SERVICE.md : Conditions d'utilisation"
echo "- LICENSE : Licence MIT"
echo ""
echo "🔧 Pour personnaliser les documents :"
echo "1. Modifiez les emails et adresses dans PRIVACY_POLICY.md et TERMS_OF_SERVICE.md"
echo "2. Remplacez 'votre-username' par votre nom d'utilisateur GitHub dans README_GITHUB.md"
echo "3. Ajoutez vos informations personnelles/entreprise" 