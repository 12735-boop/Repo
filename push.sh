#!/bin/bash

# Default commit message if none provided
MESSAGE=${1:-"Update: $(date +'%Y-%m-%d %H:%M:%S')"}

echo "🚀 Preparazione commit..."
git add .

echo "📝 Commit con messaggio: '$MESSAGE'"
git commit -m "$MESSAGE"

echo "📤 Push su GitHub..."
git push origin $(git branch --show-current)

if [ $? -eq 0 ]; then
    echo "✅ Successo! Le modifiche sono state caricate."
else
    echo "❌ Errore durante il push. Controlla le tue credenziali."
fi
