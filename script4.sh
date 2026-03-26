#!/bin/bash
# Script 4: Log File Analyzer (generic)
LOGFILE=$1
KEYWORD=${2:-"error"}

ATTEMPTS=0
MAX_ATTEMPTS=3

if [ -z "$LOGFILE" ]; then
    echo "Usage: $0 <logfile> [keyword]"
    echo "Example: $0 /var/log/syslog error"
    exit 1
fi

while [ ! -f "$LOGFILE" ]; do
    ATTEMPTS=$((ATTEMPTS + 1))
    echo "[Attempt $ATTEMPTS] File not found: $LOGFILE"
    if [ $ATTEMPTS -eq 1 ]; then
        LOGFILE="/var/log/syslog"
        echo "  Retrying with fallback: $LOGFILE"
    elif [ $ATTEMPTS -eq 2 ]; then
        LOGFILE="/var/log/kern.log"
        echo "  Retrying with fallback: $LOGFILE"
    else
        echo "Could not find a valid log file after $MAX_ATTEMPTS attempts."
        exit 1
    fi
done

if [ ! -s "$LOGFILE" ]; then
    echo "Warning: $LOGFILE exists but is empty. Nothing to analyze."
    exit 0
fi

echo "========================================"
echo "  VLC Media Player — Log File Analyzer"
echo "========================================"
echo "  Log File : $LOGFILE"
echo "  Keyword  : '$KEYWORD'"
echo "  Date     : $(date '+%d %B %Y %H:%M')"
echo "========================================"
echo ""

TMPFILE=$(mktemp)
COUNT=0
LINE_NUM=0

while IFS= read -r LINE; do
    LINE_NUM=$((LINE_NUM + 1))
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
        echo "$LINE" >> "$TMPFILE"
    fi
done < "$LOGFILE"

echo "  Total lines read    : $LINE_NUM"
echo "  Lines matching '$KEYWORD' : $COUNT"
echo ""

if [ $COUNT -gt 0 ]; then
    echo "--- Last 5 Matching Lines ---"
    tail -n 5 "$TMPFILE"
else
    echo "No lines containing '$KEYWORD' were found in $LOGFILE."
fi

rm -f "$TMPFILE"
echo ""
echo "========================================"
echo "  Analysis complete."
echo "========================================"
