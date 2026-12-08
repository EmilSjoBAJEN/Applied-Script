
#!/bin/bash

# Automatiserar Git och GitHub
# Lägger till, committar och pushar projektets ändringar

set -e

echo "=============================="
echo "      GIT AUTOMATION"
echo "=============================="

# Hitta projektets katalog
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$REPO_DIR"

# Kontrollera att katalogen är ett Git-repository
if ! git rev-parse --is-inside-work-tree > /dev/null 2>&1; then
    echo "[ERROR] Detta är inte ett Git-repository."
    exit 1
fi

echo ""
echo "[+] Lägger till ändrade och nya filer..."

git add -A

# Kontrollera om det finns ändringar att committa
if git diff --cached --quiet; then
    echo "[INFO] Det finns inga nya ändringar att spara."
    exit 0
fi

# Använd eget commit-meddelande om ett anges
COMMIT_MSG="${1:-Uppdaterar projektfiler}"

echo ""
echo "[+] Skapar commit..."
git commit -m "$COMMIT_MSG"

echo ""
echo "[+] Skickar ändringarna till GitHub..."
git push origin main

echo ""
echo "=============================="
echo "   UPPLADDNING KLAR!"
echo "=============================="

