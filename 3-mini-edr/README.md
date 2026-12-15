# Mini EDR – Windows Antivirus Test

## Overview

This project was created as part of the Applied Script course.

The purpose of this exercise is to investigate how Windows Defender responds to the EICAR antivirus test file and how security events can be collected from Windows Defender.

The project consists of a Python script and a PowerShell script.

## Files

| File | Description |
|---|---|
| `script.py` | Checks the operating system, calculates the SHA-256 hash of the EICAR test string, generates a VirusTotal URL and creates an EICAR test file. |
| `get-telemetry.ps1` | Retrieves Windows Defender detection and action events (Event IDs 1116 and 1117). |
| `dump.png` | Screenshot documenting the test results. |

## Requirements

- Windows operating system
- Python 3
- Microsoft Defender Antivirus
- PowerShell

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
- Waits three seconds.
- Attempts to read the test file to check whether it is still accessible.

### 2. Collect Windows Defender telemetry

Run:

```powershell
.\get-telemetry.ps1
```

The PowerShell script searches the Windows Defender Operational event log for:

- **Event ID 1116:** Malware detected.
- **Event ID 1117:** Antivirus action taken.

## Test Results

The following results were observed during testing:

- Windows environment successfully detected.
- SHA-256 hash successfully calculated.
- VirusTotal URL successfully generated.
- EICAR test file successfully created.
- Windows Defender detected and removed the EICAR test file during the test.
- Python could no longer read the file after the three-second wait.
- Windows Defender antivirus was enabled.
- Real-time protection was enabled.
- Antimalware service was enabled.

## Conclusion

The test demonstrated that Windows Defender detected and removed the EICAR test file.

The Python script successfully calculated the SHA-256 hash and generated a VirusTotal URL. The file was no longer available for reading after the waiting period.

This exercise demonstrates how antivirus protection can detect a known test signature and prevent access to a flagged file.

## Screenshot

See [dump.png](dump.png) for the recorded test results.

## Disclaimer

EICAR is a standardized antivirus test signature, not actual malware.

This project is intended for educational testing in a controlled Windows environment.