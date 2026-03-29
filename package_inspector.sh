#!/bin/bash
# ================================================================
# Script 2: FOSS Package Inspector
# Author : Aryan Mishra | Reg No : 24BCE10083
# Course : Open Source Software | VIT Bhopal University
# Purpose: Check if a package is installed and print its details
#          along with a philosophy note about its open-source nature
# ================================================================


# --- The package to inspect (our chosen software) ---
PACKAGE="git"


# --- Detect package manager and check installation ---
# Different distros use different package managers;
# we check for both rpm (RHEL/Fedora) and dpkg (Debian/Ubuntu).
check_installed() {
    if command -v rpm &>/dev/null; then
        # RPM-based system (CentOS, RHEL, Fedora, openSUSE)
        if rpm -q "$1" &>/dev/null; then
            echo "[FOUND via rpm] $1 is installed."
            rpm -qi "$1" | grep -E 'Version|License|Summary'
        else
            echo "[NOT FOUND] $1 is not installed (rpm)."
        fi
    elif command -v dpkg &>/dev/null; then
        # Debian-based system (Ubuntu, Mint, Debian)
        if dpkg -l "$1" 2>/dev/null | grep -q '^ii'; then
            echo "[FOUND via dpkg] $1 is installed."
            # Show version and description
            dpkg -l "$1" | grep '^ii' | awk '{print "Version:", $3}'
        else
            echo "[NOT FOUND] $1 is not installed (dpkg)."
        fi
    else
        echo "No supported package manager found (tried rpm and dpkg)."
        exit 1
    fi
}


# Run the check for our chosen package
echo "=== Inspecting package: $PACKAGE ==="
check_installed "$PACKAGE"
echo ""


# --- Case statement: philosophy note based on package name ---
# This maps each well-known FOSS tool to a one-line reflection
# on why it matters to the open-source world.
echo "=== Open Source Philosophy Note ==="
case $PACKAGE in
    git)
        echo "Git: Linus built this after a proprietary tool let him down."
        echo "      Freedom from vendor lock-in is not a luxury; it is infrastructure."
        ;;
    httpd|apache2)
        echo "Apache: the web server that built the open internet since 1995."
        ;;
    mysql|mariadb)
        echo "MySQL/MariaDB: open source at the heart of millions of apps."
        echo "               MariaDB was forked when Oracle acquired MySQL — a lesson"
        echo "               in why GPL matters."
        ;;
    firefox)
        echo "Firefox: a nonprofit fighting for an open, non-monopolised web."
        ;;
    vlc)
        echo "VLC: built by French students who wanted to stream video freely."
        echo "      Still maintained by volunteers. Plays anything."
        ;;
    python3|python)
        echo "Python: a language shaped entirely by community consensus."
        echo "         The PSF licence is deliberately permissive — growth over purity."
        ;;
    libreoffice)
        echo "LibreOffice: born from the community fork of OpenOffice when Oracle"
        echo "              acquired Sun. A real lesson in why forks exist."
        ;;
    *)
        echo "$PACKAGE: an open-source tool. Study its licence to understand its freedoms."
        ;;
esac
echo ""
echo "================================================================"
