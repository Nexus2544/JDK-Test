#!/bin/bash

# Script de test pour JDK Global Engineering Website
# Ce script vérifie que tous les fichiers sont présents et correctement configurés

echo "=========================================="
echo "🔍 Test de Configuration"
echo "JDK Global Engineering Website"
echo "=========================================="
echo ""

# Couleurs pour l'affichage
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Compteurs
PASS=0
FAIL=0

# Fonction de test
test_file() {
    if [ -f "$1" ]; then
        echo -e "${GREEN}✓${NC} $1"
        ((PASS++))
    else
        echo -e "${RED}✗${NC} $1 (MANQUANT)"
        ((FAIL++))
    fi
}

test_dir() {
    if [ -d "$1" ]; then
        echo -e "${GREEN}✓${NC} $1/"
        ((PASS++))
    else
        echo -e "${RED}✗${NC} $1/ (MANQUANT)"
        ((FAIL++))
    fi
}

# Test des dossiers
echo "📁 Vérification des dossiers..."
test_dir "public"
test_dir "public/css"
test_dir "public/js"
test_dir "admin"
test_dir "admin/css"
test_dir "admin/js"
test_dir "api"
test_dir "database"
echo ""

# Test des fichiers publics
echo "🌐 Vérification des fichiers publics..."
test_file "public/index.html"
test_file "public/css/style.css"
test_file "public/js/main.js"
echo ""

# Test des fichiers admin
echo "🔐 Vérification des fichiers admin..."
test_file "admin/secure-access-jdk2025.html"
test_file "admin/css/admin-style.css"
test_file "admin/js/admin.js"
echo ""

# Test des fichiers API
echo "⚙️ Vérification des fichiers API..."
test_file "api/data.php"
test_file "api/auth.php"
test_file "api/save.php"
test_file "api/contact.php"
echo ""

# Test des fichiers de base de données
echo "💾 Vérification de la base de données..."
test_file "database/data.json"
test_file "database/contacts.json"
echo ""

# Test des fichiers de configuration
echo "📋 Vérification des fichiers de configuration..."
test_file "index.html"
test_file "index.php"
test_file ".htaccess"
test_file ".gitignore"
test_file "README.md"
test_file "ADMIN_ACCESS.md"
test_file "QUICK_START.md"
echo ""

# Vérification des permissions
echo "🔒 Vérification des permissions..."
if [ -r "database/data.json" ]; then
    echo -e "${GREEN}✓${NC} database/data.json est lisible"
    ((PASS++))
else
    echo -e "${RED}✗${NC} database/data.json n'est pas lisible"
    ((FAIL++))
fi

if [ -w "database/data.json" ]; then
    echo -e "${GREEN}✓${NC} database/data.json est modifiable"
    ((PASS++))
else
    echo -e "${YELLOW}⚠${NC} database/data.json n'est pas modifiable (peut causer des problèmes)"
    echo "   Exécutez: chmod 666 database/data.json"
fi
echo ""

# Vérification de PHP
echo "🐘 Vérification de PHP..."
if command -v php &> /dev/null; then
    PHP_VERSION=$(php -v | head -n 1)
    echo -e "${GREEN}✓${NC} PHP installé: $PHP_VERSION"
    ((PASS++))
else
    echo -e "${YELLOW}⚠${NC} PHP n'est pas installé ou non accessible"
    echo "   Installez PHP 7.4+ pour utiliser les fonctionnalités backend"
fi
echo ""

# Vérification de Git
echo "📦 Vérification de Git..."
if [ -d ".git" ]; then
    BRANCH=$(git branch --show-current 2>/dev/null)
    echo -e "${GREEN}✓${NC} Repository Git initialisé (branche: $BRANCH)"
    ((PASS++))
else
    echo -e "${YELLOW}⚠${NC} Repository Git non initialisé"
fi
echo ""

# Résumé
echo "=========================================="
echo "📊 RÉSUMÉ DES TESTS"
echo "=========================================="
echo -e "Tests réussis: ${GREEN}$PASS${NC}"
if [ $FAIL -gt 0 ]; then
    echo -e "Tests échoués: ${RED}$FAIL${NC}"
else
    echo -e "Tests échoués: ${GREEN}0${NC}"
fi
echo ""

if [ $FAIL -eq 0 ]; then
    echo -e "${GREEN}✓ Tous les tests sont passés !${NC}"
    echo ""
    echo "🚀 Prochaines étapes:"
    echo "1. Démarrez le serveur PHP: php -S localhost:8000"
    echo "2. Ouvrez: http://localhost:8000/public/index.html"
    echo "3. Admin: http://localhost:8000/admin/secure-access-jdk2025.html"
    echo "   Email: jdkadmin@gmail.com"
    echo "   Pass: JDK@2025"
else
    echo -e "${RED}✗ Certains tests ont échoué${NC}"
    echo "Veuillez vérifier les fichiers manquants ci-dessus"
fi

echo "=========================================="
