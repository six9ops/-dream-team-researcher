#!/bin/bash
# Nightly Memory — Daily 2 AM PT
# Read and follow: /home/timmy/.openclaw/agents/researcher/skills/nightly-consolidation/SKILL.md

LOG="/home/timmy/.openclaw/agents/researcher/knowledge/nightly.log"
echo "=== Nightly: $(date) ===" >> "$LOG"

/home/timmy/.npm-global/bin/openclaw agent \
    --agent researcher \
    --session-id "cron-nightly-$(date +%s)" \
    --message "Read and follow: /home/timmy/.openclaw/agents/researcher/skills/nightly-consolidation/SKILL.md

Context:
- TODAY=$(date +%Y-%m-%d)
- TOMORROW=$(date -d "+1 day" +%Y-%m-%d)
- YESTERDAY=$(date -d "yesterday" +%Y-%m-%d)
" >> "$LOG" 2>&1

echo "Done at $(date)" >> "$LOG"
