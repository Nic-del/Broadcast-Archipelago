#!/bin/bash
# Exit on error
set -e

echo "==========================================="
echo "  COMPLETE BROADCAST LINUX INSTALLATION"
echo "==========================================="
echo ""

# STEP 1: Install Python dependencies
echo "STEP 1: Installing Python dependencies (websockets, psutil)..."
if ! command -v python3 &>/dev/null; then
    echo "[ERROR] Python 3 is not installed or not in PATH!"
    echo "Please install Python 3 and try again."
    exit 1
fi

PYTHON_CMD="python3"
echo "Using Python: $($PYTHON_CMD --version)"

if [ ! -d ".venv" ]; then
    "$PYTHON_CMD" -m venv .venv
fi

.venv/bin/python -m pip install websockets psutil

echo "[OK] Python dependencies installed successfully!"
echo ""

echo "==========================================="
echo "ALL INSTALLATIONS ARE COMPLETE!"
echo "==========================================="

