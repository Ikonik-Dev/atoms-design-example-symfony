# 🎨 Atomic Design - Symfony Project

## 📋 Description

Projet de démonstration de l'Atomic Design avec Symfony, créé pour la formation des développeurs aux bonnes pratiques de structuration des composants UI.

## 🚀 Installation

### 1. Cloner le projet

```bash
git clone [URL_DU_REPO]
cd atomDesign
```

### 2. Installer les dépendances

```bash
composer install
```

### 3. Configuration de l'environnement

```bash
# Copier le fichier d'exemple
cp .env.example .env.local

# Éditer .env.local avec vos vraies valeurs
# Notamment : APP_SECRET et DATABASE_URL
```

### 4. Configuration de la base de données

```bash
# Créer la base de données
php bin/console doctrine:database:create

# Appliquer les migrations (si présentes)
php bin/console doctrine:migrations:migrate
```

### 5. Démarrer le serveur

```bash
symfony serve
# ou
php -S localhost:8000 -t public/
```

## 🏗️ Structure du projet

```
templates/
├── atoms/           # Composants de base
│   ├── buttons/     # Boutons
│   ├── inputs/      # Champs de saisie
│   ├── labels/      # Labels
│   ├── icons/       # Icônes
│   └── typography/  # Éléments typographiques
├── molecules/       # Combinaisons d'atoms
│   ├── forms/       # Champs de formulaire
│   ├── navigation/  # Éléments de navigation
│   ├── cards/       # Cartes
│   ├── search/      # Barres de recherche
│   └── media/       # Blocs média
├── organisms/       # Combinaisons de molecules
│   ├── header/      # En-têtes
│   ├── footer/      # Pieds de page
│   └── content/     # Sections de contenu
├── templates/       # Structures de page
│   └── layouts/     # Layouts
└── pages/           # Pages complètes
    └── home/        # Pages d'accueil
```

## 🎯 Pages disponibles

-   `/` - Page d'accueil avec démonstration complète
-   `/atomic-design/button` - Exemples d'utilisation du composant bouton

## 🧩 Utilisation des composants

### Exemple d'utilisation d'un atom

```twig
{% include 'atoms/buttons/button.html.twig' with {
    'text': 'Mon bouton',
    'class': 'btn-primary',
    'type': 'submit'
} %}
```

### Exemple d'utilisation d'une molecule

```twig
{% include 'molecules/forms/form-field.html.twig' with {
    'label': 'Nom',
    'name': 'name',
    'type': 'text',
    'required': true
} %}
```

## 🔒 Sécurité

⚠️ **IMPORTANT** : Lisez le fichier [SECURITY.md](SECURITY.md) avant de contribuer au projet.

### Fichiers sensibles (ne jamais committer) :

-   `.env.local`
-   `.env.dev`
-   `.env.test`
-   `.env.prod`
-   Tout fichier contenant des mots de passe ou clés API

## 👥 Contribution

### Pour les stagiaires

1. Créer une branche pour votre fonctionnalité
2. Suivre la structure Atomic Design
3. Documenter vos composants
4. Tester vos modifications
5. Vérifier la sécurité avant push (voir SECURITY.md)

### Standards de code

-   Utiliser le pattern `|default(false)` pour les variables optionnelles
-   Documenter tous les paramètres dans les commentaires
-   Suivre la hiérarchie Atomic Design
-   Nommer les classes CSS de manière cohérente

## 🛠️ Développement

### Créer un nouveau composant atom

```twig
{# Copier le modèle depuis atoms/buttons/button.html.twig #}
{# Adapter les paramètres selon les besoins #}
{# Documenter les paramètres dans les commentaires #}
```

### Structure d'un composant

```twig
{#
    Composant [Type] : [Nom]

    Paramètres disponibles :
    - param1 (type, obligatoire/optionnel) : Description
    - param2 (type, optionnel) : Description - défaut: valeur
#}

<element class="css-class {{ class|default('') }}">
    {{ content }}
</element>
```

## 📚 Ressources

-   [Atomic Design - Brad Frost](https://atomicdesign.bradfrost.com/)
-   [Documentation Symfony](https://symfony.com/doc)
-   [Documentation Twig](https://twig.symfony.com/doc)

## 🐛 Problèmes connus

-   Aucun problème connu actuellement

## 📄 Licence

Projet éducatif - Usage libre pour la formation

## 📞 Support

Pour toute question ou problème :

1. Consulter la documentation
2. Vérifier les issues existantes
3. Contacter le formateur
