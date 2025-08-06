#!/bin/bash

# Script de vérification de sécurité avant push
# Exécuter avec : bash security-check.sh

echo "🔒 Vérification de sécurité en cours..."

# Couleurs pour l'affichage
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

ERRORS=0

echo "📋 Vérification des fichiers sensibles..."

# Vérifier que les fichiers .env sensibles ne sont pas trackés
if git ls-files | grep -E "\.(env\.dev|env\.test|env\.prod|env\.local)$" > /dev/null; then
    echo -e "${RED}❌ ERREUR: Fichiers .env sensibles trackés par Git!${NC}"
    git ls-files | grep -E "\.(env\.dev|env\.test|env\.prod|env\.local)$"
    ERRORS=$((ERRORS + 1))
else
    echo -e "${GREEN}✅ Aucun fichier .env sensible tracké${NC}"
fi

# Vérifier la présence de mots-clés sensibles dans les fichiers trackés
echo "🔍 Recherche de secrets dans le code..."

SENSITIVE_PATTERNS="password|secret|key|token|api_key|private_key"
SUSPICIOUS_FILES=$(git ls-files | xargs grep -l -i -E "$SENSITIVE_PATTERNS" 2>/dev/null | grep -v -E "\.(md|txt|example)$" || true)

if [ ! -z "$SUSPICIOUS_FILES" ]; then
    echo -e "${RED}❌ ERREUR: Mots-clés sensibles détectés dans:${NC}"
    echo "$SUSPICIOUS_FILES"
    ERRORS=$((ERRORS + 1))
else
    echo -e "${GREEN}✅ Aucun mot-clé sensible détecté${NC}"
fi

# Vérifier que .gitignore contient les patterns de sécurité
echo "📝 Vérification du .gitignore..."

REQUIRED_PATTERNS=("/.env.dev" "/.env.test" "/.env.prod" "/.env.local")
for pattern in "${REQUIRED_PATTERNS[@]}"; do
    if ! grep -q "$pattern" .gitignore; then
        echo -e "${RED}❌ ERREUR: Pattern manquant dans .gitignore: $pattern${NC}"
        ERRORS=$((ERRORS + 1))
    fi
done

if [ $ERRORS -eq 0 ]; then
    echo -e "${GREEN}✅ Toutes les vérifications sont OK!${NC}"
    echo -e "${GREEN}🚀 Votre code est prêt pour être pushé en toute sécurité${NC}"
else
    echo -e "${RED}❌ $ERRORS erreur(s) de sécurité détectée(s)${NC}"
    echo -e "${YELLOW}⚠️  Corrigez les erreurs avant de pusher!${NC}"
    exit 1
fi

# Afficher les fichiers qui vont être committés
echo ""
echo "📦 Fichiers prêts pour le commit:"
git diff --cached --name-only
git ls-files --others --exclude-standard
