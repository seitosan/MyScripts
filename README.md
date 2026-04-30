# MyScripts

Collection personnelle de scripts utilitaires organisés par catégorie.

## 🎯 Objectif

Ce repository regroupe l'ensemble des scripts que j'utilise quotidiennement, centralisés en un seul endroit pour :

- **Éviter la duplication** : un seul point de vérité pour chaque script
- **Faciliter la maintenance** : versionner, modifier et améliorer les scripts
- **Rester multi-plateforme** : chaque script propose si possible des versions macOS, Linux et Windows
- **Documenter l'usage** : chaque script dispose de son propre README avec instructions et exemples

## 📁 Organisation

Les scripts sont classés par thème dans des sous-dossiers dédiés. Chaque dossier contient :

- Le(s) script(s) pour les différents systèmes d'exploitation
- Un `README.md` avec la documentation spécifique
- Les fichiers de configuration associés si nécessaire

## 🚀 Utilisation

Clonez le repository et rendez les scripts exécutables selon votre système :

```bash
git clone git@github.com:seitosan/MyScripts.git
cd MyScripts
```

Consultez le README de chaque sous-dossier pour les instructions d'installation et d'utilisation spécifiques.

## 📋 Prérequis

- **macOS** : Bash (inclus par défaut)
- **Linux** : Bash, outils système standards (`/proc/meminfo`, `free`, `lspci`, etc.)
- **Windows** : PowerShell 5.1+

Certains scripts peuvent avoir des dépendances supplémentaires, documentées dans leur README respectif.

## 🛠️ Conventions

- **Nommage** : les scripts suivent le format `<nom>-<plateforme>.<extension>` (`.sh` pour bash, `.ps1` pour PowerShell)
- **Commits** : les messages suivent la convention [Conventional Commits](https://www.conventionalcommits.org/)
- **Branches** : `feat/` pour les nouvelles fonctionnalités, `fix/` pour les corrections, `docs/` pour la documentation

## 📝 License

Usage personnel.
