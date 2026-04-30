#!/bin/bash

# Script pour identifier les modèles Ollama compatibles avec votre machine

echo "=========================================="
echo "  Ollama Model Compatibility Checker"
echo "=========================================="
echo ""

# Détecter la RAM totale (en Go)
RAM_MB=$(vm_stat | awk '/Pages active/ {print $3}' | sed 's/\.//')
# Méthode plus fiable pour macOS
RAM_BYTES=$(sysctl -n hw.memsize)
RAM_GB=$((RAM_BYTES / 1073741824))

echo "📊 Specs de votre machine:"
echo "   RAM: ${RAM_GB} Go"

# Détecter le processeur
CPU=$(sysctl -n machdep.cpu.brand_string)
echo "   CPU: $CPU"

# Détecter si Apple Silicon
CHIP=$(sysctl -n machdep.cpu.brand_string 2>/dev/null)
if sysctl -n hw.optional.arm64 2>/dev/null | grep -q "1"; then
    CHIP_MODEL=$(sysctl -n hw.machine)
    echo "   Chip: Apple Silicon ($CHIP_MODEL)"
    IS_APPLE_SILICON=1
else
    echo "   Chip: Intel"
    IS_APPLE_SILICON=0
fi

# Détecter le GPU
if system_profiler SPDisplaysDataType 2>/dev/null | grep -q "Apple M"; then
    GPU=$(system_profiler SPDisplaysDataType | awk -F': ' '/Chip/ {print $2}' | head -1)
    echo "   GPU: $GPU (intégré)"
elif system_profiler SPDisplaysDataType 2>/dev/null | grep -q "Metal"; then
    GPU=$(system_profiler SPDisplaysDataType | awk -F': ' '/Chip/ {print $2}' | head -1)
    echo "   GPU: $GPU"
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
