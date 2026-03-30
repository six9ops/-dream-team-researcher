#!/bin/bash
# OpenClaw Update Check — Mondays 9 AM PT
# Read and follow: /home/timmy/.openclaw/agents/researcher/skills/openclaw-update/SKILL.md

LOG_FILE="/home/timmy/.openclaw/agents/researcher/crons/openclaw-update-check.log"
DATE=$(date +"%Y-%m-%d")

echo "=== OpenClaw Update Check: $DATE ===" >> "$LOG_FILE"

/home/timmy/.npm-global/bin/openclaw agent \
    --agent researcher \
    --session-id "cron-update-check-$(date +%s)" \
    --message "Read and follow: /home/timmy/.openclaw/agents/researcher/skills/openclaw-update/SKILL.md

Context:
- DATE: $DATE
" >> "$LOG_FILE" 2>&1

echo "Done at $(date)" >> "$LOG_FILE"
