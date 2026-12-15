import platform
import sys
import hashlib
import time
import os

system = platform.system()

if system == "Windows":
    print("Windows upptäckt. Scriptet fortsätter...")
else:
    print("Denna script är avsedd för Windows.")
    sys.exit()

test_data = r"X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*"

sha256_hash = hashlib.sha256(test_data.encode("utf-8")).hexdigest()

print("EICAR SHA-256:", sha256_hash)

virustotal_url = f"https://www.virustotal.com/gui/file/{sha256_hash}"

print("VirusTotal:", virustotal_url)

test_file = "eicar_test.txt"

try:
    with open(test_file, "w") as file:
        file.write(test_data)

    print("EICAR-testfil skapad.")

    time.sleep(3)

    if os.path.exists(test_file):
        print("Filen finns fortfarande kvar.")
    else:
        print("Antivirusprogrammet kan ha tagit bort filen.")

except Exception as error:
    print("Kunde inte skapa eller läsa testfilen:", error)