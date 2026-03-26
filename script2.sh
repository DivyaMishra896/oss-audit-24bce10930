#!/bin/bash
# Script 2: FOSS Package Inspector for VLC Media Player

# Check if apt/dpkg is available (Ubuntu/Zorin/Debian style)
if command -v dpkg &>/dev/null; then
    PACKAGE_MANAGER="apt/dpkg"
    PACKAGE="vlc"
elif command -v rpm &>/dev/null; then
    PACKAGE_MANAGER="rpm"
    PACKAGE="vlc"
else
    echo "Could not detect a supported package manager (dpkg or rpm)."
    exit 1
fi

echo "========================================"
echo "  FOSS Package Inspector — VLC Media Player"
echo "  Package Manager: $PACKAGE_MANAGER"
echo "========================================"
echo ""

if command -v dpkg &>/dev/null; then
    if dpkg -l | grep -q "^ii.*vlc"; then
        echo "[INSTALLED] VLC package detected."
        echo ""
        echo "--- Installed VLC Packages ---"
        dpkg -l | grep "^ii.*vlc" | awk '{print $2, $3, $4}'
    else
        echo "[NOT FOUND] VLC package not installed via apt."
    fi
else
    if rpm -q vlc &>/dev/null; then
        echo "[INSTALLED] vlc is installed."
        echo ""
        echo "--- Package Details ---"
        rpm -qi vlc | grep -E 'Version|License|Summary'
    else
        echo "[NOT FOUND] vlc is NOT installed via rpm."
    fi
fi

echo ""
echo "========================================"
echo "  VLC License Summary"
echo "========================================"
echo "VLC Media Player is GPL‑2.0‑or‑later."
echo "libVLC (core engine) is LGPL‑2.1‑or‑later,"
echo "allowing it to be embedded in proprietary apps."
echo "This is the main reason VLC runs on Windows,"
echo "macOS, iOS, Android, and many closed systems."
echo "========================================================"
