# 🔐 INFORMATIONS IMPORTANTES - JDK Global Engineering

## ⚠️ À LIRE ABSOLUMENT

Ce document contient toutes les informations critiques pour l'utilisation et la gestion du site web.

---

## 🔑 ACCÈS ADMINISTRATION (CONFIDENTIEL)

### URL d'Accès Secrète
```
https://votre-domaine.com/admin/secure-access-jdk2025.html
```

⚠️ **Cette URL n'est pas accessible depuis le site public et doit rester confidentielle**

### Identifiants de Connexion
```
Email    : jdkadmin@gmail.com
Mot de passe : JDK@2025
```

### ⚠️ SÉCURITÉ : À FAIRE IMMÉDIATEMENT EN PRODUCTION

1. **Changer le mot de passe** :
   - Ouvrir le fichier `/api/auth.php`
   - Modifier les lignes 24-25 avec vos nouveaux identifiants
   - Utiliser un mot de passe fort (12+ caractères, majuscules, minuscules, chiffres, symboles)

2. **Renommer l'URL d'administration** (optionnel mais recommandé) :
   - Renommer `/admin/secure-access-jdk2025.html` en un nom unique
   - Exemple : `/admin/access-xyz789-unique.html`
   - Garder ce nouveau nom secret

---

## 📁 STRUCTURE DU PROJET

```
webapp/
│
├── 🌐 PUBLIC (Site visible par tous)
│   ├── index.html          # Page d'accueil
│   ├── css/style.css       # Styles du site
│   └── js/main.js          # Scripts du site
│
├── 🔐 ADMIN (Administration - Accès restreint)
│   ├── secure-access-jdk2025.html  # Page de connexion (URL SECRÈTE)
│   ├── css/admin-style.css         # Styles admin
│   └── js/admin.js                 # Scripts admin
│
├── ⚙️ API (Backend - Ne pas modifier sans connaissance)
│   ├── data.php       # Récupération des données
│   ├── auth.php       # Authentification (CONTIENT LES IDENTIFIANTS)
│   ├── save.php       # Sauvegarde des modifications
│   └── contact.php    # Gestion formulaire de contact
│
└── 💾 DATABASE (Base de données JSON)
    ├── data.json      # Données du site (IMPORTANT)
    └── contacts.json  # Messages reçus via formulaire
```

---

## 🎨 PERSONNALISATION

### Changer les Couleurs du Site

Éditez `/public/css/style.css` (lignes 2-7) :

```css
:root {
    --primary-color: #0066cc;    /* Bleu principal - Modifiable */
    --secondary-color: #ff9900;  /* Orange - Modifiable */
    --dark-color: #1a1a2e;       /* Bleu foncé - Modifiable */
}
```

### Modifier le Contenu du Site

**Via l'interface d'administration (Recommandé)** :
1. Connectez-vous à l'admin
2. Utilisez les menus pour modifier :
   - Informations de l'entreprise
   - Valeurs et engagements
   - Projets réalisés
   - Membres de l'équipe

**Via le fichier JSON (Avancé)** :
- Éditez `/database/data.json` directement
- ⚠️ Respectez le format JSON (virgules, guillemets, accolades)
- Faites une sauvegarde avant modification

---

## 👥 ÉQUIPE INITIALE CONFIGURÉE

L'organigramme contient 5 membres par défaut :

1. **Directeur Général (DG)** - Niveau 1
2. **Directeur Technique (DT)** - Niveau 2
3. **Directeur Technique Adjoint (DTA)** - Niveau 3
4. **Responsable QHSE** - Niveau 3
5. **Chef Topographe (Chef Topo)** - Niveau 3

Vous pouvez ajouter/modifier/supprimer des membres via l'administration.

---

## 🚀 DÉMARRAGE RAPIDE

### En Local (Développement)

```bash
cd /home/user/webapp

# Option 1 : Serveur PHP intégré
php -S localhost:8000

# Option 2 : Avec Apache/Nginx
# Copier le projet dans /var/www/html/

# Accès :
# Site : http://localhost:8000/public/index.html
# Admin : http://localhost:8000/admin/secure-access-jdk2025.html
```

### En Production (Serveur Web)

1. Uploader tous les fichiers sur votre hébergement
2. Configurer les permissions :
   ```bash
   chmod 755 database/
   chmod 666 database/*.json
   ```
3. Accéder au site via votre domaine
4. **IMPORTANT** : Changer les identifiants admin !

---

## 📞 FORMULAIRE DE CONTACT

Les messages reçus via le formulaire sont stockés dans :
```
/database/contacts.json
```

Pour consulter les messages :
- Télécharger le fichier `contacts.json` via FTP
- OU consulter directement sur le serveur
- Format : JSON avec nom, email, sujet, message, date

**Note** : Pas d'interface admin pour les messages (peut être ajoutée)

---

## 🛠️ MAINTENANCE

### Sauvegardes Recommandées

**Fichiers à sauvegarder régulièrement** :
- `/database/data.json` (données du site)
- `/database/contacts.json` (messages)

**Fréquence** : Hebdomadaire ou avant chaque modification importante

### Mise à Jour du Contenu

1. Se connecter à l'administration
2. Modifier le contenu souhaité
3. Cliquer sur "Enregistrer"
4. Vérifier sur le site public que les modifications apparaissent

### Problèmes Courants

**Les modifications ne s'affichent pas** :
- Vider le cache du navigateur (Ctrl+F5)
- Vérifier que la sauvegarde a réussi
- Vérifier les permissions du fichier data.json

**Impossible de se connecter à l'admin** :
- Vérifier l'URL (copier-coller depuis ce document)
- Vérifier les identifiants (email et mot de passe)
- Vider le cache et cookies du navigateur

**Erreur 500 sur l'admin** :
- Vérifier que PHP est installé
- Vérifier les permissions des fichiers
- Consulter les logs d'erreur du serveur

---

## 📊 HÉBERGEMENT RECOMMANDÉ

### Pour Débutants (Gratuit)
- **InfinityFree** : https://infinityfree.net/
- **000webhost** : https://www.000webhost.com/

### Pour Production (Payant)
- **OVH** : À partir de 2€/mois
- **Hostinger** : À partir de 1.99€/mois
- **DigitalOcean** : VPS à partir de 5$/mois

**Prérequis obligatoires** :
- Support PHP 7.4+
- Accès FTP ou gestionnaire de fichiers
- Base de données non requise (utilise JSON)

---

## 🔒 CHECKLIST DE SÉCURITÉ

Avant de mettre en ligne :

- [ ] Changer le mot de passe admin
- [ ] Renommer l'URL d'administration (optionnel)
- [ ] Activer HTTPS/SSL
- [ ] Vérifier les permissions des fichiers
- [ ] Tester le formulaire de contact
- [ ] Faire une sauvegarde initiale
- [ ] Configurer les sauvegardes automatiques
- [ ] Tester sur plusieurs navigateurs
- [ ] Tester sur mobile et tablette
- [ ] Mettre à jour les informations de contact

---

## 📧 CONTACT TECHNIQUE

Pour toute question technique ou problème :
1. Consulter README.md
2. Consulter QUICK_START.md
3. Consulter DEPLOYMENT.md
4. Vérifier les logs d'erreur serveur

---

## 📝 HISTORIQUE DES VERSIONS

**Version 1.0.0** (Janvier 2025)
- ✅ Site public complet
- ✅ Interface d'administration
- ✅ API backend PHP
- ✅ Base de données JSON
- ✅ Documentation complète
- ✅ Responsive design
- ✅ Sécurité de base

---

## ⚠️ AVERTISSEMENTS IMPORTANTS

1. **Ne jamais partager** :
   - L'URL d'administration
   - Les identifiants de connexion
   - Le contenu du fichier `auth.php`

2. **Toujours sauvegarder** :
   - Avant toute modification importante
   - Les fichiers `/database/*.json`
   - Hebdomadairement en production

3. **Ne jamais supprimer** :
   - Le dossier `/database/`
   - Les fichiers `/api/*.php`
   - Le fichier `data.json`

4. **Tester en local** :
   - Avant toute modification majeure
   - Sur une copie du site
   - Avec plusieurs navigateurs

---

## 🎉 FÉLICITATIONS !

Vous avez maintenant toutes les informations pour gérer votre site web professionnel.

**Conservez ce document en lieu sûr !**

---

**Document créé le** : Janvier 2025  
**Dernière mise à jour** : Janvier 2025  
**Version** : 1.0.0
