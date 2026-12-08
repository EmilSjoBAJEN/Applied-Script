
#!/usr/bin/env bash

# Automatiserar Git och GitHub
# Add, commit, pull och push

set -e

echo "=============================="
echo "      GIT AUTOMATION"
echo "=============================="

# Hitta projektets rotkatalog
REPO_DIR="$(git rev-parse --show-toplevel)"
cd "$REPO_DIR"

# Lägg till nya och ändrade filer
echo ""
echo "[+] Lägger till filer..."
git add -A

# Kontrollera om det finns ändringar
if ! git diff --cached --quiet; then

    COMMIT_MSG="${1:-Uppdaterar projektfiler}"

    echo ""
    echo "[+] Skapar commit..."
    git commit -m "$COMMIT_MSG"

else
    echo ""
    echo "[INFO] Inga nya ändringar att committa."
fi

# Hämta senaste ändringarna från GitHub
echo ""
echo "[+] Hämtar ändringar från GitHub..."
git pull --rebase origin main

# Skicka ändringarna till GitHub
echo ""
echo "[+] Skickar ändringar till GitHub..."
git push origin main

echo ""
echo "=============================="
echo "      GITHUB KLART!"
echo "=============================="

