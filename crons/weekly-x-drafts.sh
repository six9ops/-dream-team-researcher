#!/bin/bash
# Weekly X Drafts — Sundays 7 PM PT
# Read and follow: /home/timmy/.openclaw/agents/researcher/skills/weekly-x-drafts/SKILL.md

LOG_FILE="/home/timmy/.openclaw/agents/researcher/crons/weekly-x-drafts.log"
NEXT_WEEK=$(date -d "next week" +"%B %d")

echo "=== Weekly X Drafts: $NEXT_WEEK ===" >> "$LOG_FILE"

/home/timmy/.npm-global/bin/openclaw agent \
    --agent writer \
    --session-id "cron-weekly-x-$(date +%s)" \
    --message "Read and follow: /home/timmy/.openclaw/agents/researcher/skills/weekly-x-drafts/SKILL.md

Context:
- NEXT_WEEK: $NEXT_WEEK
" >> "$LOG_FILE" 2>&1

echo "Done at $(date)" >> "$LOG_FILE"
