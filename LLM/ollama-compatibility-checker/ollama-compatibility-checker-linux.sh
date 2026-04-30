#!/bin/bash

# Script pour identifier les modèles Ollama compatibles avec votre machine (Linux)

echo "=========================================="
echo "  Ollama Model Compatibility Checker"
echo "=========================================="
echo ""

# Détecter la RAM totale (en Go)
if [ -f /proc/meminfo ]; then
    RAM_KB=$(grep MemTotal /proc/meminfo | awk '{print $2}')
    RAM_GB=$((RAM_KB / 1024 / 1024))
else
    RAM_GB=$(free -g | awk '/^Mem:/{print $2}')
fi

echo "📊 Specs de votre machine:"
echo "   RAM: ${RAM_GB} Go"

# Détecter le processeur
if command -v lscpu &> /dev/null; then
    CPU=$(lscpu | grep "Model name" | cut -d: -f2 | xargs)
elif [ -f /proc/cpuinfo ]; then
    CPU=$(grep "model name" /proc/cpuinfo | head -n 1 | cut -d: -f2 | xargs)
else
    CPU="Inconnu"
fi
echo "   CPU: $CPU"

# Détecter l'architecture
ARCH=$(uname -m)
if [ "$ARCH" == "aarch64" ]; then
    echo "   Arch: ARM64"
    IS_ARM=1
else
    echo "   Arch: x86_64"
    IS_ARM=0
fi

# Détecter le GPU
if command -v lspci &> /dev/null; then
    GPU=$(lspci | grep -i vga | head -n 1 | cut -d: -f3 | xargs)
    echo "   GPU: ${GPU:-Non détecté}"
elif command -v glxinfo &> /dev/null; then
    GPU=$(glxinfo | grep "OpenGL renderer" | head -n 1 | cut -d: -f2 | xargs)
    echo "   GPU: ${GPU:-Non détecté}"
else
    echo "   GPU: Non détecté (installez lspci ou glxinfo pour plus de détails)"
fi

echo ""
echo "=========================================="
echo "  Modèles recommandés"
echo "=========================================="
echo ""

# Fonction pour vérifier si un modèle est compatible
check_model() {
    local model_name=$1
    local ram_required=$2  # en Go
    local params=$3
    local notes=$4
    
    if [ "$RAM_GB" -ge "$ram_required" ]; then
        echo "✅ $model_name ($params) - Min: ${ram_required}Go RAM"
        if [ -n "$notes" ]; then
            echo "   💡 $notes"
        fi
    else
        echo "❌ $model_name ($params) - Nécessite ${ram_required}Go RAM minimum"
    fi
}

echo "🔹 Petits modèles (rapides, moins précis):"
echo "-------------------------------------------"
check_model "tinyllama" 2 "1.1B" "Idéal pour tests rapides"
check_model "phi3" 4 "3.8B" "Bon pour Q&A simple"
check_model "gemma:2b" 4 "2B" "Léger et efficace"
echo ""

echo "🔹 Modèles moyens (bon équilibre):"
echo "-------------------------------------------"
check_model "llama3.2" 8 "3B" "Polyvalent, bon pour la plupart des tâches"
check_model "llama3.1" 8 "8B" "Très bon modèle généraliste"
check_model "mistral" 8 "7B" "Excellent pour le raisonnement"
check_model "qwen2.5" 8 "7B" "Fort en coding et maths"
echo ""

echo "🔹 Modèles grands (plus précis, plus lents):"
echo "-------------------------------------------"
check_model "llama3.1" 16 "70B (quantized)" "Performance pro (4-bit quantized)"
check_model "mixtral" 16 "8x7B" "MoE, excellent qualité/prix"
check_model "qwen2.5-coder" 16 "32B" "Spécialisé coding (quantized)"
echo ""

echo "🔹 Modèles très grands (machine puissante):"
echo "-------------------------------------------"
check_model "llama3.3" 32 "70B" "Full precision, qualité max"
check_model "deepseek-r1" 32 "70B" "Raisonnement avancé"
echo ""

echo "=========================================="
echo "  Commandes utiles"
echo "=========================================="
echo ""
echo "Pour installer un modèle:"
echo "  ollama pull <nom_du_modèle>"
echo ""
echo "Pour lister les modèles installés:"
echo "  ollama list"
echo ""
echo "Pour exécuter un modèle:"
echo "  ollama run <nom_du_modèle>"
echo ""
echo "Exemple: ollama pull llama3.2 && ollama run llama3.2"
echo ""
echo "=========================================="
