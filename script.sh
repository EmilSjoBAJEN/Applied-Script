
#!/bin/bash

# Mitt första Bash-script
# Samlar in grundläggande systeminformation

echo "=============================="
echo "     SYSTEMINFORMATION"
echo "=============================="

echo ""
echo "Användare:"
whoami

echo ""
echo "Datornamn:"
hostname

echo ""
echo "Datum och tid:"
date

echo ""
echo "Nuvarande katalog:"
pwd

echo ""
echo "Linux-version:"
uname -r

echo ""
echo "Systemets drifttid:"
uptime

echo ""
echo "Diskutrymme:"
df -h /

echo ""
echo "Minne:"
free -h

echo ""
echo "Nätverksinformation:"
ip -brief addr
echo ""
echo "[+] SYSTEMINFORMATION"
uname -a

echo ""
echo "[+] LINUX-VERSION"
cat /etc/os-release

echo ""
echo "[+] PROCESSOR"
lscpu

echo ""
echo "[+] MINNE"
free -h




echo ""
echo "=============================="
echo "       KLART!"
echo "=============================="

