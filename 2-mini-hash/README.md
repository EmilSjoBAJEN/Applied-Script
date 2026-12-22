
# 2 - Mini Hash: MD5 Hash Cracker

## Overview

This project demonstrates how MD5 password hashing works and how Hashcat can be used to recover passwords from their hashes.

The project was created as part of the Applied Script course.

## Files

| File | Description |
|---|---|
| `safe-hash.py` | Generates 10 random numeric passwords and calculates their MD5 hashes. |
| `my_passwords.txt` | Contains the generated MD5 hashes, one per line. |
| `crack-hash.sh` | Runs Hashcat to perform a mask attack against the hashes. |

## Password Generation

The Python script uses the `secrets` module to generate random numeric passwords.

- Number of passwords: 10
- Password length: 11 digits
- Hash algorithm: MD5

Only the hashes are saved in `my_passwords.txt`. Plaintext passwords are not printed by the generator.

## Hashcat

Hashcat is used with the following settings:
## PWNED!
All 10 password hashes cracked! Try harder next time.
![Pwned](pwned.png)

- Hash mode: `-m 0` (MD5)
- Attack mode: `-a 3` (Mask attack)
- Mask: `?d?d?d?d?d?d?d?d?d?d?d`

The mask tells Hashcat to test combinations consisting of 11 digits.

## Results

Hashcat successfully recovered all 10 generated passwords.

**Result: 10 out of 10 hashes recovered.**

## Security Notes

MD5 is not suitable for storing passwords securely.

It is a fast hashing algorithm, which makes brute-force attacks much easier.

Modern password storage should use dedicated password hashing algorithms such as Argon2id, scrypt or bcrypt.

## Disclaimer

This project is intended for educational purposes only. All hashes were generated locally for testing.

