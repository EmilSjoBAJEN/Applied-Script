
#!/usr/bin/env python3
# -*- coding: utf-8 -*-

"""
Password and Hash Generator

Generates random numeric passwords and calculates their MD5 hashes.

Author: Frans Schartau
Purpose: Educational use only.
"""

import secrets
import hashlib

# Inställningar
PWD_LGT = 11
NO_PASS = 10


def generate_random_number_string():
    """
    Generates a random numeric password.

    Returns:
        str: A random string containing digits (0-9).
    """
    return ''.join(secrets.choice("0123456789") for _ in range(PWD_LGT))


def md5_hash(text):
    """
    Calculates the MD5 hash of a given string.

    Returns:
        str: The hexadecimal MD5 hash.
    """
    return hashlib.md5(text.encode("utf-8")).hexdigest()


def main():
    """
    Generates passwords and prints only their MD5 hashes.
    """

    for _ in range(NO_PASS):
        password = generate_random_number_string()
        hash_value = md5_hash(password)

        print(hash_value)


if __name__ == "__main__":
    main()

