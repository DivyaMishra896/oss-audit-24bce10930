#!/bin/bash
# Script 5: Open Source Manifesto Generator — VLC Focus
echo "========================================"
echo "  VLC Media Player — OSS Manifesto Generator"
echo "========================================"
echo ""
echo "Answer three questions to generate your personal"
echo "open-source philosophy statement."
echo ""

read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

DATE=$(date '+%d %B %Y')
AUTHOR=$(whoami)
OUTPUT="manifesto_${AUTHOR}.txt"

echo "========================================" > "$OUTPUT"
echo "  MY OPEN SOURCE MANIFESTO"              >> "$OUTPUT"
echo "  Author : $AUTHOR"                      >> "$OUTPUT"
echo "  Date   : $DATE"                        >> "$OUTPUT"
echo "  Software Audited: VLC Media Player (GPL/LGPL)" >> "$OUTPUT"
echo "========================================"  >> "$OUTPUT"
echo ""                                         >> "$OUTPUT"

echo "Every day, I rely on $TOOL — a piece of software that someone"    >> "$OUTPUT"
echo "built, shared, and refused to lock away. To me, freedom means"   >> "$OUTPUT"
echo "$FREEDOM. That single word is why VLC exists in the world."      >> "$OUTPUT"
echo ""                                                                  >> "$OUTPUT"
echo "VLC Media Player is released under GPL‑2.0‑or‑later, while its core engine" >> "$OUTPUT"
echo "libVLC is under LGPL‑2.1‑or‑later. This means anyone can study"   >> "$OUTPUT"
echo "and modify VLC completely, yet companies can embed libVLC into"   >> "$OUTPUT"
echo "their own apps without releasing all of their code. This is a"    >> "$OUTPUT"
echo "pragmatic balance between freedom and adoption."                  >> "$OUTPUT"
echo ""                                                                  >> "$OUTPUT"
echo "I believe in that same spirit. One day, I want to build"          >> "$OUTPUT"
echo "$BUILD — and when I do, I will share it freely, the way the"      >> "$OUTPUT"
echo "VLC project shared its code with me. Because open source is not"  >> "$OUTPUT"
echo "just a licence. It is a promise: that media playback should be"   >> "$OUTPUT"
echo "accessible to everyone, on every platform, without boundaries."  >> "$OUTPUT"
echo ""                                                                  >> "$OUTPUT"
echo "========================================"  >> "$OUTPUT"
echo "  Signed: $AUTHOR | $DATE"                >> "$OUTPUT"
echo "========================================"  >> "$OUTPUT"

echo ""
echo "[Saved] Your manifesto has been written to: $OUTPUT"
echo ""
echo "--- Your Manifesto ---"
echo ""
cat "$OUTPUT"
