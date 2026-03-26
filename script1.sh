#!/bin/bash
# Script 1: System Identity Report for VLC Media Player
STUDENT_NAME="Divya Mishra"
SOFTWARE_CHOICE="VLC Media Player"

KERNEL=$(uname -r)
USER_NAME=$(whoami)
UPTIME=$(uptime -p)
CURRENT_DATE=$(date '+%A, %d %B %Y %H:%M')
DISTRO=$(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')

echo "========================================================"
echo "          Open Source Audit — $STUDENT_NAME"
echo "          Software Under Audit: $SOFTWARE_CHOICE"
echo "========================================================"
echo ""
echo "  Distribution : $DISTRO"
echo "  Kernel       : $KERNEL"
echo "  User         : $USER_NAME"
echo "  Uptime       : $UPTIME"
echo "  Date/Time    : $CURRENT_DATE"
echo ""
echo "========================================================"
echo "  License: VLC Media Player is released under"
echo "  the GNU Lesser General Public License (LGPL)"
echo "  plus the GNU General Public License (GPL)."
echo "========================================================"
