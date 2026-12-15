import platform
import sys
import hashlib
import time

system = platform.system()

if system == "Windows":
    print("Windows upptäckt. Scriptet fortsätter...")
else:
    print("Detta script är avsett för Windows.")
    sys.exit()

# EICAR test string
test_data = r"X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*"

# Calculate SHA-256
sha256_hash = hashlib.sha256(test_data.encode("utf-8")).hexdigest()

print("EICAR SHA-256:", sha256_hash)

# Generate VirusTotal URL
virustotal_url = f"https://www.virustotal.com/gui/file/{sha256_hash}"

print("VirusTotal:", virustotal_url)

# Create EICAR test file
test_file = "eicar_test.txt"

try:
    with open(test_file, "w") as file:
        file.write(test_data)

    print("EICAR-testfil skapad.")

    # Wait for antivirus scan
    time.sleep(3)

    # Try to read the file
    with open(test_file, "r") as file:
        content = file.read()

    print("Filen finns kvar och kan läsas.")

except FileNotFoundError:
    print("Filen kunde inte hittas. Den kan ha tagits bort eller satts i karantän.")

except PermissionError:
    print("Filen finns, men åtkomst nekades.")

except OSError as error:
    print("Ett fel uppstod vid läsning eller skrivning:", error)