#!/bin/bash
# Script 3: Disk and Permission Auditor for VLC Media Player
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/usr/lib" "/usr/share" "/opt")

echo "=============================================="
echo "  VLC Media Player — Directory Audit Report"
echo "  Date: $(date '+%d %B %Y %H:%M')"
echo "=============================================="
echo ""
printf "%-20s %-25s %-10s\n" "Directory" "Permissions (owner/group)" "Size"
echo "--------------------------------------------------------------"

for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld "$DIR" | awk '{print $3, $4}')
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        printf "%-20s %-25s %-10s\n" "$DIR" "$PERMS" "$SIZE"
    else
        printf "%-20s %-35s\n" "$DIR" "[ Does not exist ]"
    fi
done

echo ""
echo "=============================================="
echo "  VLC Installation Locations"
echo "=============================================="

echo "Is VLC installed?" $(which vlc || echo "No")
echo "VLC path: $(which vlc 2>/dev/null || echo "-")"
echo "VLC binary permissions: $(ls -lh $(which vlc) 2>/dev/null | awk '{print $1, $3, $4}')" 2>/dev/null
echo "Is libVLC installed? $(ls -l /usr/lib/libvlc* 2>/dev/null || echo "No")"
