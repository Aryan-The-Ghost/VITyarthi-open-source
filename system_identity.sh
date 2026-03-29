#!/bin/bash
# ================================================================
# Script 1: System Identity Report
# Author : Aryan Mishra | Reg No : 24BCE10083
# Course : Open Source Software | VIT Bhopal University
# Purpose: Display system information as a welcome/audit screen
# ================================================================


# --- Student and project variables ---
STUDENT_NAME="Aryan Mishra"
REG_NUMBER="24BCE10083"
SOFTWARE_CHOICE="Git"


# --- Capture system information using command substitution ---
KERNEL=$(uname -r)                        # Linux kernel release string
ARCH=$(uname -m)                           # CPU architecture
USER_NAME=$(whoami)                        # Current logged-in user
HOME_DIR=$HOME                             # Home directory of current user
UPTIME=$(uptime -p)                        # Human-readable uptime
CURRENT_DATE=$(date '+%A, %d %B %Y')       # e.g. Sunday, 29 March 2026
CURRENT_TIME=$(date '+%H:%M:%S %Z')        # e.g. 13:45:00 IST


# --- Distro name from /etc/os-release (works on all modern distros) ---
if [ -f /etc/os-release ]; then
    DISTRO=$(grep '^PRETTY_NAME' /etc/os-release | cut -d'=' -f2 | tr -d '"')
else
    DISTRO=$(uname -s)   # Fallback to kernel OS name
fi


# --- Determine licence for the OS kernel ---
# The Linux kernel is licensed under GPL v2.
# Git (chosen software) is also GPL v2.
OS_LICENCE="GNU General Public Licence v2 (GPL v2)"


# --- Display the report ---
echo "================================================================"
echo "       OPEN SOURCE AUDIT — $STUDENT_NAME ($REG_NUMBER)"
echo "================================================================"
echo ""
echo "  Chosen Software : $SOFTWARE_CHOICE"
echo ""
echo "--- SYSTEM INFORMATION ---"
echo "  Distribution    : $DISTRO"
echo "  Kernel Version  : $KERNEL"
echo "  Architecture    : $ARCH"
echo ""
echo "--- USER INFORMATION ---"
echo "  Logged-in User  : $USER_NAME"
echo "  Home Directory  : $HOME_DIR"
echo ""
echo "--- TIME & UPTIME ---"
echo "  Current Date    : $CURRENT_DATE"
echo "  Current Time    : $CURRENT_TIME"
echo "  System Uptime   : $UPTIME"
echo ""
echo "--- LICENCE ---"
echo "  This Linux OS runs under:"
echo "  $OS_LICENCE"
echo "  Source: https://www.kernel.org/doc/html/latest/process/license-rules.html"
echo ""
echo "================================================================"
