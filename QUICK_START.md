# 🚀 Guide de Démarrage Rapide - JDK Global Engineering

## Accès Immédiat

### 🌐 Site Public
Ouvrez dans votre navigateur :
```
http://localhost/public/index.html
```
ou simplement
```
http://localhost/
```

### 🔐 Administration (URL Secrète)
```
http://localhost/admin/secure-access-jdk2025.html
```

**Identifiants** :
- Email : `jdkadmin@gmail.com`
- Mot de passe : `JDK@2025`

## ⚡ Démarrage Rapide avec PHP Built-in Server

Si vous n'avez pas de serveur web installé, utilisez le serveur PHP intégré :

```bash
cd /home/user/webapp
php -S localhost:8000
```

Puis accédez à :
- Site : http://localhost:8000/public/index.html
- Admin : http://localhost:8000/admin/secure-access-jdk2025.html

## 📋 Checklist de Configuration

### ✅ Étape 1 : Vérifier PHP
```bash
php -v
```
Version minimale requise : PHP 7.4

### ✅ Étape 2 : Permissions
```bash
chmod 755 database/
chmod 666 database/data.json
chmod 666 database/contacts.json
```

### ✅ Étape 3 : Tester l'API
```bash
# Test de lecture des données
curl http://localhost:8000/api/data.php

# Test d'authentification
curl -X POST http://localhost:8000/api/auth.php \
  -H "Content-Type: application/json" \
  -d '{"email":"jdkadmin@gmail.com","password":"JDK@2025"}'
```

## 🎨 Personnalisation Rapide

### Changer les Couleurs
Éditez `public/css/style.css` ligne 2-7 :
```css
:root {
    --primary-color: #0066cc;    /* Votre couleur primaire */
    --secondary-color: #ff9900;  /* Votre couleur secondaire */
}
```

### Modifier le Logo/Nom
Éditez `database/data.json` :
```json
{
  "company": {
    "name": "Votre Nom d'Entreprise",
    "slogan": "Votre Slogan"
  }
}
```

### Ajouter des Projets/Valeurs/Membres
Utilisez l'interface d'administration ou éditez directement `database/data.json`

## 🔧 Configuration Serveur Web

### Apache
1. Copiez le projet dans `/var/www/html/jdk/`
2. Le fichier `.htaccess` est déjà configuré
3. Activez mod_rewrite : `sudo a2enmod rewrite`
4. Redémarrez : `sudo service apache2 restart`

### Nginx
Ajoutez cette configuration :
```nginx
server {
    listen 80;
    server_name votre-domaine.com;
    root /chemin/vers/webapp;
    index index.php index.html;

    location / {
        try_files $uri $uri/ /public/index.html;
    }

    location ~ \.php$ {
        fastcgi_pass unix:/var/run/php/php7.4-fpm.sock;
        fastcgi_index index.php;
        include fastcgi_params;
    }

    location ^~ /database/ {
        deny all;
    }
}
```

## 🌍 Déploiement en Production

### Option 1 : Hébergement Partagé (cPanel)
1. Compressez le dossier : `tar -czf jdk-website.tar.gz *`
2. Uploadez via FTP ou gestionnaire de fichiers
3. Décompressez dans `public_html/`
4. Configurez les permissions
5. Testez l'accès

### Option 2 : VPS/Serveur Dédié
```bash
# Cloner le projet
git clone <votre-repo> /var/www/jdk

# Configurer les permissions
sudo chown -R www-data:www-data /var/www/jdk
sudo chmod 755 /var/www/jdk/database
sudo chmod 666 /var/www/jdk/database/*.json

# Configurer le serveur web (Apache/Nginx)
# Activer SSL/HTTPS (Let's Encrypt recommandé)
```

### Option 3 : Hébergement Gratuit
**InfinityFree** (Recommandé) :
1. Créez un compte sur https://infinityfree.net/
2. Créez un site web
3. Uploadez les fichiers via FTP
4. Votre site sera accessible immédiatement

## 📱 Test Responsive

Testez sur différents appareils :
- 📱 Mobile : 375px - 767px
- 📱 Tablette : 768px - 1199px
- 💻 Desktop : 1200px+

Utilisez les outils de développement du navigateur (F12) pour tester.

## 🐛 Dépannage Express

### Erreur 500 sur les API
```bash
# Vérifier les logs PHP
tail -f /var/log/apache2/error.log
# ou
tail -f /var/log/php-fpm/error.log
```

### Modifications non sauvegardées
```bash
# Vérifier les permissions
ls -la database/
# Devrait montrer : -rw-rw-rw- pour data.json
```

### Style non appliqué
- Vider le cache du navigateur (Ctrl+F5)
- Vérifier la console pour erreurs 404

## 📞 Support

Pour toute question :
1. Consultez le README.md complet
2. Vérifiez ADMIN_ACCESS.md pour l'administration
3. Consultez les logs d'erreur

## 🎯 Prochaines Étapes

1. ✅ Testez le site public
2. ✅ Connectez-vous à l'administration
3. ✅ Personnalisez le contenu
4. ✅ Ajoutez vos projets
5. ✅ Configurez l'équipe
6. ✅ Testez le formulaire de contact
7. ✅ Déployez en production

---

**Bon développement ! 🚀**
