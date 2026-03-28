#!/usr/bin/env bash
# Decrypt a test file using AES-256-CBC.
#
# Usage (CI):
#   TEST_ENCRYPTION_KEY="${{ secrets.TEST_ENCRYPTION_KEY }}" ./scripts/decrypt_tests.sh
#
# Usage (local):
#   TEST_ENCRYPTION_KEY="key" ./scripts/decrypt_tests.sh

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENCRYPTED="${REPO_ROOT}/tests/test_solution.py.enc"
PLAINTEXT="${REPO_ROOT}/tests/test_solution.py"

KEY="${1:-${TEST_ENCRYPTION_KEY:-}}"

if [[ -z "${KEY}" ]]; then
  echo "ERROR: No encryption key. Set TEST_ENCRYPTION_KEY or pass as 1st arg." >&2
  exit 1
fi

if [[ ! -f "${ENCRYPTED}" ]]; then
  echo "ERROR: Encrypted file not found: ${ENCRYPTED}" >&2
  exit 1
fi

openssl enc -aes-256-cbc -pbkdf2 -a -d \
  -in  "${ENCRYPTED}" \
  -out "${PLAINTEXT}" \
  -pass pass:"${KEY}"

echo "Decrypted: ${ENCRYPTED} -> ${PLAINTEXT}"
