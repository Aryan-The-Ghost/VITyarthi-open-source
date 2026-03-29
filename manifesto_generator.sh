#!/bin/bash
# ================================================================
# Script 5: Open Source Manifesto Generator
# Author : Aryan Mishra | Reg No : 24BCE10083
# Course : Open Source Software | VIT Bhopal University
# Purpose: Interactively generate a personalised open-source
#          philosophy statement and save it to a .txt file.
# ================================================================


# --- Note on aliases ---
# In a shell session, you might define: alias genmanifesto='./manifesto.sh'
# This is the aliases concept: a short name for a longer command.
# Aliases make frequently used scripts more accessible.


echo "================================================================"
echo "       OPEN SOURCE MANIFESTO GENERATOR"
echo "       VIT Bhopal University | OSS Course"
echo "================================================================"
echo ""
echo "Answer three questions to generate your personal open source manifesto."
echo ""


# --- Collect user input interactively ---
# read -p prints a prompt and waits for the user to type a response
read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD


# --- Validate that the user entered something for each question ---
if [ -z "$TOOL" ] || [ -z "$FREEDOM" ] || [ -z "$BUILD" ]; then
    echo ""
    echo "Error: All three questions must be answered."
    exit 1
fi


# --- Capture current date for the manifesto timestamp ---
DATE=$(date '+%d %B %Y')
TIME=$(date '+%H:%M:%S')


# --- Define the output filename ---
# whoami captures the current username to make the filename unique
OUTPUT="manifesto_$(whoami).txt"


# --- Compose the manifesto paragraph and write to file ---
# > creates the file (or overwrites if it exists)
# >> appends subsequent lines
echo "================================================================" > "$OUTPUT"
echo "  OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "  Author : $(whoami) | Date: $DATE | Time: $TIME" >> "$OUTPUT"
echo "================================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "Every day, I rely on $TOOL — a tool that was built openly," >> "$OUTPUT"
echo "shared freely, and improved by people I have never met." >> "$OUTPUT"
echo "It works because someone chose to make it free, not just free" >> "$OUTPUT"
echo "as in free beer, but free as in $FREEDOM." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "That choice changed what I can build. And I believe that if I" >> "$OUTPUT"
echo "build $BUILD, I should make the same choice — to share it," >> "$OUTPUT"
echo "to open it, and to let the next person stand on my work" >> "$OUTPUT"
echo "the way I stood on the work of others." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "Open source is not just a licence. It is a way of thinking" >> "$OUTPUT"
echo "about knowledge, about sharing, and about what software is for." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "                          — $(whoami), $DATE" >> "$OUTPUT"
echo "================================================================" >> "$OUTPUT"


# --- Confirm and display the manifesto ---
echo ""
echo "Manifesto saved to: $OUTPUT"
echo ""
echo "--- Your Manifesto ---"
cat "$OUTPUT"
echo ""
echo "================================================================"
