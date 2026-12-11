#!/usr/bin/env bash
# Create today's journal note from a template
file="days/$(date +%F).md"
if [ -e "$file" ]; then
  echo "Already exists: $file"
else
  cat > "$file" << NOTE
# $(date +%F)

## What I learned

## Commands I practised

## Problem I hit and how I fixed it

## Tomorrow
NOTE
  echo "Created: $file"
fi
nano "$file"
