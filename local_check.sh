#!/bin/bash
# Exit immediately if a command exits with a non-zero status
set -e

echo "========================================="
echo "RUNNING LOCAL PRE-DEPLOYMENT CHECKS"
echo "========================================="

# 1. Check if Python 3 is installed
if ! command -v python3 &> /dev/null; then
    echo "[ERROR] Python3 is not installed. Aborting."
    exit 1
else
    echo "[SUCCESS] Python3 detected: $(python3 --version)"
fi

# 2. Syntax check Python code without running it
echo "Checking app.py for syntax errors..."
python3 -m py_compile app.py

echo "[SUCCESS] All local checks passed successfully!"
echo "========================================="