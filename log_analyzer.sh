#!/bin/bash
# ================================================================
# Script 4: Log File Analyzer
# Author : Aryan Mishra | Reg No : 24BCE10083
# Course : Open Source Software | VIT Bhopal University
# Usage  : ./log_analyzer.sh /path/to/logfile [keyword]
# Example: ./log_analyzer.sh /var/log/syslog error
# ================================================================


# --- Accept log file path as first argument ---
LOGFILE=$1


# --- Accept optional keyword; default to 'error' if not provided ---
# ${2:-"error"} uses parameter expansion: if $2 is unset, use 'error'
KEYWORD=${2:-"error"}


# --- Counter for matching lines ---
COUNT=0


# --- Check if the user provided a file argument ---
if [ -z "$LOGFILE" ]; then
    echo "Usage: $0 /path/to/logfile [keyword]"
    echo "Example: $0 /var/log/syslog error"
    exit 1
fi


# --- Check if the file exists and is a regular file ---
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File '$LOGFILE' not found or is not a regular file."
    exit 1
fi


# --- Check if file is empty; retry prompt if it is ---
if [ ! -s "$LOGFILE" ]; then
    echo "Warning: '$LOGFILE' is empty."
    read -p "Enter an alternative log file path: " ALT_FILE
    if [ -f "$ALT_FILE" ] && [ -s "$ALT_FILE" ]; then
        LOGFILE="$ALT_FILE"
    else
        echo "Alternative file also empty or not found. Exiting."
        exit 1
    fi
fi


echo "================================================================"
echo "LOG FILE ANALYSIS REPORT"
echo "File    : $LOGFILE"
echo "Keyword : '$KEYWORD' (case-insensitive)"
echo "================================================================"


# --- Read the file line by line using while-read loop ---
# IFS= prevents stripping of leading/trailing whitespace from each line
# -r flag prevents backslash interpretation
while IFS= read -r LINE; do
    # Check if the current line contains the keyword (case-insensitive)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))   # Increment counter
    fi
done < "$LOGFILE"


# --- Print the summary count ---
echo ""
echo "Result: Keyword '$KEYWORD' found $COUNT time(s) in $LOGFILE"
echo ""


# --- Print the last 5 matching lines ---
# grep -i for case-insensitive, piped to tail for last 5 results
if [ $COUNT -gt 0 ]; then
    echo "Last 5 matching lines:"
    echo "------------------------"
    grep -i "$KEYWORD" "$LOGFILE" | tail -5
else
    echo "No lines matching '$KEYWORD' found in the file."
fi


echo ""
echo "================================================================"
