# JDK Global Engineering - Site Web Professionnel

Site vitrine professionnel pour le Cabinet d'Étude en Ingénierie JDK Global Engineering.

## 🎯 Caractéristiques

### Partie Publique
- **Page d'accueil** : Présentation dynamique avec hero section
- **Nos Valeurs** : Affichage des valeurs et engagements du cabinet
- **Projets Réalisés** : Portfolio de projets avec descriptions détaillées
- **Équipe** : Organigramme hiérarchique de l'équipe
- **Contact** : Formulaire de contact et informations

### Partie Administration (Accès Sécurisé)
- Dashboard avec statistiques
- Gestion complète des informations de l'entreprise
- CRUD pour les valeurs, projets et membres de l'équipe
- Interface intuitive et moderne

## 🔐 Accès Administration

### URL Secrète
L'accès à l'administration se fait via une URL secrète :
```
/admin/secure-access-jdk2025.html
```

### Identifiants de Connexion
- **Email** : jdkadmin@gmail.com
- **Mot de passe** : JDK@2025

⚠️ **Important** : Cette URL n'est pas accessible depuis le site public et doit être conservée confidentielle.

## 🛠️ Technologies Utilisées

- **Frontend** : HTML5, CSS3, JavaScript (ES6+)
- **Backend** : PHP
- **Base de données** : JSON (stockage fichier)
- **Design** : Responsive, animations CSS
- **Polices** : Google Fonts (Poppins)

## 📁 Structure du Projet

```
webapp/
├── public/                 # Site public
│   ├── index.html         # Page d'accueil
│   ├── css/
│   │   └── style.css      # Styles du site public
│   ├── js/
│   │   └── main.js        # Scripts du site public
│   └── images/            # Images du site
├── admin/                 # Administration
│   ├── secure-access-jdk2025.html  # Page d'admin (URL secrète)
│   ├── css/
│   │   └── admin-style.css
│   └── js/
│       └── admin.js
├── api/                   # API PHP
│   ├── data.php          # Récupération des données
│   ├── auth.php          # Authentification
│   ├── save.php          # Sauvegarde des données
│   └── contact.php       # Gestion des contacts
└── database/             # Stockage JSON
    ├── data.json         # Données principales
    └── contacts.json     # Messages de contact
```

## 🚀 Installation & Déploiement

### Prérequis
- Serveur web (Apache, Nginx)
- PHP 7.4 ou supérieur
- Permissions d'écriture sur le dossier `database/`

### Installation Locale

1. Cloner le repository :
```bash
git clone <votre-repo>
cd webapp
```

2. Configurer le serveur web pour pointer vers le dossier `public/` comme racine

3. Donner les permissions d'écriture :
```bash
chmod 755 database/
chmod 666 database/data.json
```

4. Accéder au site via votre navigateur :
```
http://localhost/
```

### Déploiement sur GitHub Pages (avec Backend)

Pour déployer avec un backend fonctionnel, vous aurez besoin d'un hébergeur supportant PHP. Options recommandées :

#### Option 1 : Hébergement Gratuit avec PHP
- **InfinityFree** : https://infinityfree.net/
- **000webhost** : https://www.000webhost.com/
- **Heroku** avec buildpack PHP

#### Option 2 : GitHub Pages + Backend séparé
1. Déployer la partie frontend sur GitHub Pages
2. Héberger l'API PHP sur un service séparé
3. Mettre à jour les URLs API dans les fichiers JavaScript

### Déploiement Simple (Frontend Only sur GitHub Pages)

Si vous souhaitez uniquement déployer le frontend sur GitHub Pages :

1. Créer un repository sur GitHub
2. Pousser le code :
```bash
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin <votre-repo-url>
git push -u origin main
```

3. Activer GitHub Pages dans les paramètres du repository
4. Le site sera accessible à : `https://username.github.io/repository-name/public/`

⚠️ **Note** : Sans backend PHP, les fonctionnalités d'administration et de contact ne fonctionneront pas.

## 🎨 Personnalisation

### Couleurs du Thème
Les couleurs peuvent être modifiées dans les variables CSS :

**public/css/style.css** :
```css
:root {
    --primary-color: #0066cc;    /* Bleu principal */
    --secondary-color: #ff9900;  /* Orange */
    --dark-color: #1a1a2e;       /* Bleu foncé */
}
```

### Contenu Initial
Les données initiales sont dans `database/data.json` :
- Informations de l'entreprise
- 4 valeurs prédéfinies
- 3 projets exemples
- 5 membres d'équipe (DG, DT, DTA, QHSE, Chef Topo)

## 📱 Responsive Design

Le site est entièrement responsive et s'adapte à tous les appareils :
- Desktop (1200px+)
- Tablette (768px - 1199px)
- Mobile (< 768px)

## 🔒 Sécurité

### Mesures de Sécurité Implémentées
1. **URL d'administration secrète** : Non accessible depuis le site public
2. **Authentification** : Email + mot de passe requis
3. **Session** : Gestion de session avec sessionStorage
4. **Validation** : Validation des entrées côté client et serveur
5. **Sanitization** : Échappement HTML pour prévenir XSS

### Recommandations
- Changer le mot de passe par défaut en production
- Utiliser HTTPS en production
- Implémenter un rate limiting pour les tentatives de connexion
- Ajouter un système de logs pour l'administration

## 📊 Fonctionnalités d'Administration

### Dashboard
- Statistiques en temps réel
- Actions rapides
- Vue d'ensemble des contenus

### Gestion des Valeurs
- Ajouter / Modifier / Supprimer
- Icône emoji personnalisable
- Description complète

### Gestion des Projets
- Portfolio complet
- Catégories et années
- Résultats mesurables

### Gestion de l'Équipe
- Organigramme hiérarchique (3 niveaux)
- Relations parent-enfant
- Descriptions des rôles

### Informations de l'Entreprise
- Nom et slogan
- Description
- Coordonnées complètes

## 🐛 Dépannage

### Problème : L'administration ne se charge pas
- Vérifier que PHP est bien installé
- Vérifier les permissions du dossier `database/`
- Vérifier la console du navigateur pour les erreurs

### Problème : Impossible de sauvegarder les modifications
- Vérifier les permissions d'écriture sur `database/data.json`
- Vérifier que le serveur PHP a accès au fichier
- Vérifier les logs d'erreur PHP

### Problème : Le formulaire de contact ne fonctionne pas
- Vérifier que `api/contact.php` est accessible
- Créer le fichier `database/contacts.json` si nécessaire
- Vérifier les permissions d'écriture

## 📝 Licence

© 2025 JDK Global Engineering. Tous droits réservés.

## 👨‍💻 Support

Pour toute question ou assistance, contactez l'équipe de développement.

---

**Version** : 1.0.0  
**Dernière mise à jour** : Janvier 2025
