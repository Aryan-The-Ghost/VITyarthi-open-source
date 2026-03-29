#!/bin/bash
# ================================================================
# Script 3: Disk and Permission Auditor
# Author : Aryan Mishra | Reg No : 24BCE10083
# Course : Open Source Software | VIT Bhopal University
# Purpose: Loop through system directories and report permissions
#          and disk usage. Also check Git config directory.
# ================================================================


# --- Array of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/lib/git-core")


echo "================================================================"
echo "         DIRECTORY AUDIT REPORT"
echo "         $(date '+%d %B %Y %H:%M:%S')"
echo "================================================================"
printf "%-25s %-20s %-10s %s\n" "Directory" "Permissions/Owner" "Size" "Status"
echo "----------------------------------------------------------------"


# --- Loop through each directory in the array ---
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Extract permissions, owner, and group using awk
        # ls -ld format: permissions links owner group size date name
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3 ":" $4}')
        # du -sh: summarise disk usage in human-readable form
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        printf "%-25s %-20s %-10s %s\n" "$DIR" "$PERMS ($OWNER)" "$SIZE" "EXISTS"
    else
        # Directory does not exist on this system
        printf "%-25s %-20s %-10s %s\n" "$DIR" "-" "-" "NOT FOUND"
    fi
done


echo "================================================================"
echo ""


# --- Check Git's configuration directory and files ---
# Git stores its system-wide config at /etc/gitconfig
# and user-level config at ~/.gitconfig
echo "--- Git Configuration Audit ---"


GIT_SYSTEM_CONFIG="/etc/gitconfig"
GIT_USER_CONFIG="$HOME/.gitconfig"
GIT_CORE_DIR="/usr/lib/git-core"


for GIT_PATH in "$GIT_SYSTEM_CONFIG" "$GIT_USER_CONFIG" "$GIT_CORE_DIR"; do
    if [ -e "$GIT_PATH" ]; then
        PERMS=$(ls -ld "$GIT_PATH" | awk '{print $1, $3, $4}')
        echo "  $GIT_PATH"
        echo "    Permissions: $PERMS"
    else
        echo "  $GIT_PATH : does not exist on this system"
    fi
done


echo ""
echo "================================================================"
