# 🌐 Configuration GitHub Pages pour NutriScan

Ce guide vous explique comment configurer GitHub Pages pour héberger les pages légales de NutriScan (Politique de confidentialité et Conditions d'utilisation).

## 📋 Prérequis

- Dépôt GitHub créé et configuré
- Fichiers légaux déjà présents dans le dépôt

## 🚀 Étapes de configuration

### 1. Activer GitHub Pages

1. **Allez sur votre dépôt GitHub**
2. **Cliquez sur "Settings"** (onglet en haut)
3. **Faites défiler jusqu'à "Pages"** (section dans la barre latérale)
4. **Dans "Source", sélectionnez "Deploy from a branch"**
5. **Choisissez la branche "main"**
6. **Sélectionnez le dossier "/ (root)"**
7. **Cliquez sur "Save"**

### 2. Créer la page d'accueil

Créez un fichier `index.html` à la racine du dépôt :

```html
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NutriScan - Informations Légales</title>
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
            line-height: 1.6;
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            color: #333;
        }
        .header {
            text-align: center;
            margin-bottom: 40px;
            padding: 20px;
            background: linear-gradient(135deg, #4CAF50, #2E7D32);
            color: white;
            border-radius: 10px;
        }
        .nav {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin: 30px 0;
        }
        .nav a {
            padding: 12px 24px;
            background: #4CAF50;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            transition: background 0.3s;
        }
        .nav a:hover {
            background: #2E7D32;
        }
        .footer {
            text-align: center;
            margin-top: 40px;
            padding: 20px;
            border-top: 1px solid #eee;
            color: #666;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>🍎 NutriScan</h1>
        <p>Scanner Nutritionnel Intelligent</p>
        <p>Informations Légales et Politiques</p>
    </div>

    <div class="nav">
        <a href="PRIVACY_POLICY.md">Politique de Confidentialité</a>
        <a href="TERMS_OF_SERVICE.md">Conditions d'Utilisation</a>
        <a href="https://github.com/santultimate/nutriscan">Code Source</a>
    </div>

    <div class="content">
        <h2>Bienvenue sur les pages légales de NutriScan</h2>
        
        <p>NutriScan est une application mobile innovante qui transforme votre smartphone en scanner nutritionnel intelligent. Cette page regroupe toutes les informations légales importantes concernant l'utilisation de notre application.</p>

        <h3>📋 Documents disponibles :</h3>
        <ul>
            <li><strong>Politique de Confidentialité</strong> : Comment nous collectons, utilisons et protégeons vos données personnelles</li>
            <li><strong>Conditions d'Utilisation</strong> : Les règles d'utilisation de l'application NutriScan</li>
        </ul>

        <h3>🔒 Protection de vos données</h3>
        <p>Nous nous engageons à protéger votre vie privée et à être transparents sur l'utilisation de vos données. Toutes les informations collectées sont utilisées uniquement pour améliorer votre expérience utilisateur.</p>

        <h3>📞 Contact</h3>
        <p>Pour toute question concernant ces documents ou l'application NutriScan :</p>
        <ul>
            <li><strong>Email :</strong> privacy@nutriscan.app</li>
            <li><strong>Support :</strong> support@nutriscan.app</li>
            <li><strong>Site web :</strong> https://nutriscan.app</li>
        </ul>
    </div>

    <div class="footer">
        <p>&copy; 2024 NutriScan. Tous droits réservés.</p>
        <p>Dernière mise à jour : 4 août 2024</p>
    </div>
</body>
</html>
```

### 3. Personnaliser les liens

Dans le fichier `index.html` créé :
1. Remplacez `votre-username` par votre nom d'utilisateur GitHub
2. Modifiez les emails de contact
3. Ajustez les informations selon vos besoins

### 4. Pousser les modifications

```bash
# Ajouter le fichier index.html
git add index.html

# Commiter les changements
git commit -m "Add GitHub Pages index.html for legal pages"

# Pousser vers GitHub
git push origin main
```

### 5. Vérifier le déploiement

1. **Attendez quelques minutes** pour que GitHub Pages se déploie
2. **Allez sur** `https://santultimate.github.io/nutriscan`
3. **Vérifiez** que la page s'affiche correctement
4. **Testez** les liens vers les documents légaux

## 🔧 Personnalisation avancée

### Ajouter un domaine personnalisé

Si vous avez un domaine (ex: nutriscan.app) :

1. **Dans les paramètres GitHub Pages**, ajoutez votre domaine
2. **Créez un fichier CNAME** à la racine avec votre domaine
3. **Configurez les DNS** de votre domaine

### Améliorer le design

Vous pouvez personnaliser le CSS dans `index.html` pour :
- Changer les couleurs
- Ajouter des animations
- Améliorer la responsivité
- Intégrer votre logo

## 📱 Intégration dans l'application

Dans votre application Flutter, vous pouvez maintenant utiliser ces URLs :

```dart
// Dans votre code Flutter
const String privacyPolicyUrl = 'https://santultimate.github.io/nutriscan/PRIVACY_POLICY.md';
const String termsOfServiceUrl = 'https://santultimate.github.io/nutriscan/TERMS_OF_SERVICE.md';
```

## ✅ Vérification finale

- [ ] GitHub Pages activé
- [ ] Page d'accueil créée et personnalisée
- [ ] Liens vers les documents légaux fonctionnels
- [ ] URLs mises à jour dans l'application
- [ ] Test sur mobile réussi

## 🎉 Résultat

Vos pages légales sont maintenant accessibles publiquement sur :
- **Page d'accueil :** `https://santultimate.github.io/nutriscan`
- **Politique de confidentialité :** `https://santultimate.github.io/nutriscan/PRIVACY_POLICY.md`
- **Conditions d'utilisation :** `https://santultimate.github.io/nutriscan/TERMS_OF_SERVICE.md`

---

**Note :** Tous les exemples utilisent maintenant votre nom d'utilisateur GitHub `santultimate`. 