#!/bin/bash
# Skill Review — Saturdays 10 AM PT
# Read and follow: /home/timmy/.openclaw/agents/researcher/skills/skill-review/SKILL.md

LOG="/home/timmy/.openclaw/agents/researcher/crons/skill-review.log"
echo "=== Skill Review: $(date) ===" >> "$LOG"

/home/timmy/.npm-global/bin/openclaw agent \
    --agent researcher \
    --session-id "cron-skill-review-$(date +%s)" \
    --message "Read and follow: /home/timmy/.openclaw/agents/researcher/skills/skill-review/SKILL.md

Context:
- DATE=$(date +%Y-%m-%d)
" >> "$LOG" 2>&1

echo "Done at $(date)" >> "$LOG"
