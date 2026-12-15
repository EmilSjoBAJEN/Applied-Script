# Mini EDR – Windows Antivirus Test

## Overview

This project was created as part of the Applied Script course.

The purpose is to investigate how Windows Defender responds to the EICAR antivirus test file and how security events can be collected from Windows Defender.

The project consists of a Python script and a PowerShell script.

## Files

| File | Description |
|---|---|
| `script.py` | Checks the operating system, calculates the SHA-256 hash of the EICAR test string, generates a VirusTotal URL and creates an EICAR test file. |
| `get-telemetry.ps1` | Retrieves Windows Defender detection and action events (Event IDs 1116 and 1117). |
| `dump.png` | Screenshot documenting the test results. |

## How to Run

### 1. Run the Python script

Open PowerShell in the project directory and run:

```powershell
python .\script.py
```

The script:
- Verifies that the operating system is Windows.
- Calculates the SHA-256 hash of the EICAR test string.
- Generates a VirusTotal URL using the hash.
- Creates an EICAR test file.
- Waits three seconds and checks whether the file still exists.

### 2. Collect Windows Defender telemetry

Run:

```powershell
.\get-telemetry.ps1
```

The PowerShell script searches the Windows Defender Operational event log for:

- **Event ID 1116:** Malware detected.
- **Event ID 1117:** Antivirus action taken.

## Test Results

- Windows environment successfully detected.
- SHA-256 hash successfully calculated.
- VirusTotal URL successfully generated.
- EICAR test file successfully created.
- The test file remained present after the three-second wait.
- Windows Defender antivirus was enabled.
- Real-time protection was enabled.
- Antimalware service was enabled.
- No Event ID 1116 or 1117 events were found during the test.

### Conclusion

The scripts executed successfully and collected the available Windows Defender telemetry.

However, no EICAR-related detection or remediation event was found during this test. Therefore, the test does not confirm that Windows Defender detected or quarantined the EICAR test file.

## Screenshot

See [dump.png](dump.png) for the recorded test results.

## Disclaimer

EICAR is a standardized antivirus test signature, not actual malware.

This project is intended for educational testing in a controlled Windows environment.