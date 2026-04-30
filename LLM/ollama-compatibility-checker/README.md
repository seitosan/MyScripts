# Ollama Compatibility Checker

Script multi-plateforme qui analyse les spécifications de votre machine et identifie quels modèles Ollama sont compatibles en fonction de votre RAM disponible.

## 📂 Versions disponibles

| OS | Fichier | Prérequis |
|----|---------|-----------|
| **macOS** | `ollama-compatibility-checker.sh` | macOS (Apple Silicon ou Intel) |
| **Linux** | `ollama-compatibility-checker-linux.sh` | Bash, `/proc/meminfo` ou `free` |
| **Windows** | `ollama-compatibility-checker-windows.ps1` | PowerShell 5.1+ |

## 🚀 Utilisation

### macOS

```bash
chmod +x ollama-compatibility-checker.sh
./ollama-compatibility-checker.sh
```

### Linux

```bash
chmod +x ollama-compatibility-checker-linux.sh
./ollama-compatibility-checker-linux.sh
```

### Windows (PowerShell)

```powershell
.\ollama-compatibility-checker-windows.ps1
```

> **Note :** Si vous obtenez une erreur d'exécution sur Windows, vous devrez peut-être modifier la politique d'exécution :
> ```powershell
> Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
> ```

## Catégories de modèles vérifiés

| Catégorie | RAM minimum | Exemples |
|-----------|-------------|----------|
| Petits modèles | 2-4 Go | tinyllama, phi3, gemma:2b |
| Modèles moyens | 8 Go | llama3.2, llama3.1:8b, mistral, qwen2.5 |
| Grands modèles | 16 Go | llama3.1:70b (quantized), mixtral, qwen2.5-coder |
| Très grands modèles | 32 Go | llama3.3:70b, deepseek-r1 |

## Commandes Ollama utiles

```bash
# Installer un modèle
ollama pull <nom_du_modèle>

# Lister les modèles installés
ollama list

# Exécuter un modèle
ollama run <nom_du_modèle>

# Exemple complet
ollama pull llama3.2 && ollama run llama3.2
```
