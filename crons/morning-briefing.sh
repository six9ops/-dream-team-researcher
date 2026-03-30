#!/bin/bash
# Morning Briefing — Daily 8 AM PT
# Read and follow: /home/timmy/.openclaw/agents/researcher/skills/morning-briefing/SKILL.md

LOG_FILE="/home/timmy/.openclaw/agents/researcher/crons/morning-briefing.log"
DATE=$(date +"%Y-%m-%d")

echo "=== Morning Briefing: $DATE ===" >> "$LOG_FILE"

/home/timmy/.npm-global/bin/openclaw agent \
    --agent researcher \
    --session-id "cron-morning-briefing-$(date +%s)" \
    --message "Read and follow: /home/timmy/.openclaw/agents/researcher/skills/morning-briefing/SKILL.md

Context:
- DATE: $DATE
- Deliver briefing directly to Timothy via message tool.
" >> "$LOG_FILE" 2>&1

echo "Done at $(date)" >> "$LOG_FILE"
