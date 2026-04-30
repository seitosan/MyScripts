# Script pour identifier les modèles Ollama compatibles avec votre machine (Windows)

Write-Host "=========================================="
Write-Host "  Ollama Model Compatibility Checker"
Write-Host "=========================================="
Write-Host ""

# Détecter la RAM totale (en Go)
$ComputerSystem = Get-CimInstance Win32_ComputerSystem
$RAM_Bytes = $ComputerSystem.TotalPhysicalMemory
$RAM_GB = [math]::Round($RAM_Bytes / 1GB)

Write-Host "📊 Specs de votre machine:"
Write-Host "   RAM: $RAM_GB Go"

# Détecter le processeur
$CPU = (Get-CimInstance Win32_Processor).Name | Select-Object -First 1
Write-Host "   CPU: $CPU"

# Détecter l'architecture
$Arch = $env:PROCESSOR_ARCHITECTURE
if ($Arch -eq "ARM64") {
    Write-Host "   Arch: ARM64"
} else {
    Write-Host "   Arch: x86_64"
}

# Détecter le GPU
$GPU = (Get-CimInstance Win32_VideoController).Name | Select-Object -First 1
Write-Host "   GPU: $GPU"

Write-Host ""
Write-Host "=========================================="
Write-Host "  Modèles recommandés"
Write-Host "=========================================="
Write-Host ""

# Fonction pour vérifier si un modèle est compatible
function Check-Model {
    param(
        [string]$ModelName,
        [int]$RamRequired,
        [string]$Params,
        [string]$Notes
    )
    
    if ($RAM_GB -ge $RamRequired) {
        Write-Host "✅ $ModelName ($Params) - Min: ${RamRequired}Go RAM"
        if ($Notes) {
            Write-Host "   💡 $Notes"
        }
    } else {
        Write-Host "❌ $ModelName ($Params) - Nécessite ${RamRequired}Go RAM minimum"
    }
}

Write-Host "🔹 Petits modèles (rapides, moins précis):"
Write-Host "-------------------------------------------"
Check-Model -ModelName "tinyllama" -RamRequired 2 -Params "1.1B" -Notes "Idéal pour tests rapides"
Check-Model -ModelName "phi3" -RamRequired 4 -Params "3.8B" -Notes "Bon pour Q&A simple"
Check-Model -ModelName "gemma:2b" -RamRequired 4 -Params "2B" -Notes "Léger et efficace"
Write-Host ""

Write-Host "🔹 Modèles moyens (bon équilibre):"
Write-Host "-------------------------------------------"
Check-Model -ModelName "llama3.2" -RamRequired 8 -Params "3B" -Notes "Polyvalent, bon pour la plupart des tâches"
Check-Model -ModelName "llama3.1" -RamRequired 8 -Params "8B" -Notes "Très bon modèle généraliste"
Check-Model -ModelName "mistral" -RamRequired 8 -Params "7B" -Notes "Excellent pour le raisonnement"
Check-Model -ModelName "qwen2.5" -RamRequired 8 -Params "7B" -Notes "Fort en coding et maths"
Write-Host ""

Write-Host "🔹 Modèles grands (plus précis, plus lents):"
Write-Host "-------------------------------------------"
Check-Model -ModelName "llama3.1" -RamRequired 16 -Params "70B (quantized)" -Notes "Performance pro (4-bit quantized)"
Check-Model -ModelName "mixtral" -RamRequired 16 -Params "8x7B" -Notes "MoE, excellent qualité/prix"
Check-Model -ModelName "qwen2.5-coder" -RamRequired 16 -Params "32B" -Notes "Spécialisé coding (quantized)"
Write-Host ""

Write-Host "🔹 Modèles très grands (machine puissante):"
Write-Host "-------------------------------------------"
Check-Model -ModelName "llama3.3" -RamRequired 32 -Params "70B" -Notes "Full precision, qualité max"
Check-Model -ModelName "deepseek-r1" -RamRequired 32 -Params "70B" -Notes "Raisonnement avancé"
Write-Host ""

Write-Host "=========================================="
Write-Host "  Commandes utiles"
Write-Host "=========================================="
Write-Host ""
Write-Host "Pour installer un modèle:"
Write-Host "  ollama pull <nom_du_modèle>"
Write-Host ""
Write-Host "Pour lister les modèles installés:"
Write-Host "  ollama list"
Write-Host ""
Write-Host "Pour exécuter un modèle:"
Write-Host "  ollama run <nom_du_modèle>"
Write-Host ""
Write-Host "Exemple: ollama pull llama3.2 && ollama run llama3.2"
Write-Host ""
Write-Host "=========================================="
