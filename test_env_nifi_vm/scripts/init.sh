#!/bin/bash
set -e

echo "🔧 Vérification de l'environnement..."
if [[ -f /.dockerenv ]]; then
    echo "✅ Docker est disponible"
else
    echo "⚠️ Docker n'est pas disponible dans ce WSL"
fi

echo "🐳 Vérification de Docker Compose..."
if command -v docker-compose &> /dev/null; then
    echo "✅ Docker Compose est installé : $(docker-compose --version)"
else
    echo "⚠️ Docker Compose n'est pas disponible"
fi

echo "� Vérification de git et curl..."
if command -v git &> /dev/null; then
    echo "✅ Git est installé"
fi

if command -v curl &> /dev/null; then
    echo "✅ Curl est installé"
fi

echo "✅ Vérification terminée."
echo ""
echo "ℹ️ Note: Vous êtes sur WSL. Pour utiliser Docker, lancez vos commandes sur la VM Azure."
echo "   Connectez-vous à la VM avec: ssh azureuser@172.167.222.27"
