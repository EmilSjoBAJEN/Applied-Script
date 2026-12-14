
#!/bin/bash

# MD5 Hash Cracker
# Anvander Hashcat for att testa egna hashvarden

# Hitta skriptets katalog
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Standardinstallningar
HASH_FILE="${1:-$SCRIPT_DIR/my_passwords.txt}"
MASK="${2:-?d?d?d?d?d?d?d?d?d?d?d}"

HASH_TYPE=0
ATTACK_MODE=3

echo "=================================="
echo "        MD5 HASH CRACKER"
echo "=================================="

# Kontrollera Hashcat
if ! command -v hashcat >/dev/null 2>&1; then
    echo "[ERROR] Hashcat ar inte installerat!"
    exit 1
fi

# Kontrollera hashfilen
if [ ! -f "$HASH_FILE" ]; then
    echo "[ERROR] Hashfilen hittades inte: $HASH_FILE"
    exit 1
fi

echo "[+] Hashcat version:"
hashcat --version

echo ""
echo "[+] Hashfil: $HASH_FILE"
echo "[+] Mask: $MASK"
echo ""

echo "[+] Startar Hashcat..."

hashcat -m "$HASH_TYPE" -a "$ATTACK_MODE" "$HASH_FILE" "$MASK" -O -w 3

echo ""
echo "[+] Resultat:"
hashcat -m "$HASH_TYPE" "$HASH_FILE" --show

echo ""
echo "[+] Hashcat-korning avslutad!"

