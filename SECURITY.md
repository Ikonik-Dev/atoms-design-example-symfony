# 🔒 Guide de Sécurité - Atomic Design Project

## ⚠️ FICHIERS SENSIBLES À NE JAMAIS COMMITTER

### 1. Fichiers d'environnement

-   ❌ `.env.local` - Variables locales
-   ❌ `.env.dev` - Variables de développement (contient APP_SECRET)
-   ❌ `.env.test` - Variables de test
-   ❌ `.env.prod` - Variables de production
-   ✅ `.env` - Seulement les valeurs par défaut sécurisées

### 2. Fichiers de configuration sensibles

-   ❌ `/config/secrets/prod/prod.decrypt.private.php`
-   ❌ `/auth.json` (Composer)
-   ❌ Fichiers de logs (`*.log`)
-   ❌ Fichiers de base de données (`*.db`, `*.sqlite`)

### 3. Dossiers à ignorer

-   ❌ `/var/` - Cache et logs Symfony
-   ❌ `/vendor/` - Dépendances Composer
-   ❌ `/node_modules/` - Dépendances Node.js
-   ❌ `/.vscode/` - Configuration IDE
-   ❌ `/.idea/` - Configuration PHPStorm

## 🛡️ BONNES PRATIQUES AVANT PUSH

### 1. Vérifier le statut Git

```bash
git status
```

### 2. Vérifier les fichiers à committer

```bash
git diff --cached
```

### 3. Vérifier qu'aucun secret n'est présent

```bash
# Rechercher des mots-clés sensibles
grep -r "password\|secret\|key\|token" --exclude-dir=vendor --exclude-dir=var .
```

### 4. Utiliser git-secrets (optionnel)

```bash
# Installation
npm install -g git-secrets

# Configuration
git secrets --register-aws
git secrets --install
```

## 🔧 CONFIGURATION SÉCURISÉE

### 1. Variables d'environnement sécurisées

**Fichier `.env` (à committer) :**

```bash
APP_ENV=dev
APP_SECRET=
DATABASE_URL="postgresql://app:!ChangeMe!@127.0.0.1:5432/app?serverVersion=16&charset=utf8"
```

**Fichier `.env.local` (à NE PAS committer) :**

```bash
APP_SECRET=your_real_secret_here
DATABASE_URL="postgresql://username:password@localhost:5432/dbname"
```

### 2. Génération de secrets sécurisés

```bash
# Générer un APP_SECRET
php bin/console secrets:generate-keys
```

## 🚨 EN CAS DE COMMIT ACCIDENTEL

### 1. Si le commit n'est pas encore pushé

```bash
# Retirer le fichier du commit
git rm --cached .env.dev
git commit --amend -m "Remove sensitive file"
```

### 2. Si le commit est déjà pushé

```bash
# Supprimer définitivement de l'historique (DANGEREUX)
git filter-branch --force --index-filter 'git rm --cached --ignore-unmatch .env.dev' --prune-empty --tag-name-filter cat -- --all
git push origin --force --all
```

⚠️ **Attention :** Changer immédiatement tous les secrets exposés !

## ✅ CHECKLIST AVANT PUSH

-   [ ] Vérifier que `.gitignore` est à jour
-   [ ] Vérifier qu'aucun fichier `.env.*` (sauf `.env`) n'est tracké
-   [ ] Vérifier qu'aucun secret n'est dans le code
-   [ ] Vérifier que les logs sont ignorés
-   [ ] Tester que l'application fonctionne après clone fresh

## 📝 FORMATION ÉQUIPE

### Pour les stagiaires :

1. **JAMAIS** committer de mots de passe ou clés API
2. **TOUJOURS** vérifier `git status` avant `git add`
3. **TOUJOURS** utiliser des variables d'environnement pour les secrets
4. **DEMANDER** en cas de doute sur un fichier à committer

### Commandes utiles :

```bash
# Voir les fichiers ignorés
git status --ignored

# Voir ce qui va être committé
git diff --staged

# Annuler un git add
git reset HEAD fichier.txt
```

## 🆘 CONTACTS URGENCE

En cas de leak de sécurité :

1. Contacter immédiatement le responsable technique
2. Changer immédiatement tous les secrets compromis
3. Nettoyer l'historique Git si nécessaire
4. Documenter l'incident

---

_Ce guide doit être lu par tous les membres de l'équipe avant le premier commit._
