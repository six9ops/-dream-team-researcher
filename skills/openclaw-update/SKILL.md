# OpenClaw Update Check Skill

## Trigger
When cron fires (Mondays 9 AM PT).

## Workflow

1. **Log Start**
   - Write skills/_usage/openclaw-update/[DATE].json
   - Fields: startTime, status: "running"

2. **Run Update Check** — `openclaw update-check`

3. **If Update Available**
   - Fetch release notes
   - Save summary to /home/timmy/.openclaw/pending-update.md
   - Include: version, release date, key changes
   - Note: "Run `openclaw update` to install when ready"

4. **If No Update**
   - Log "Already on latest version"

5. **Log End**
   - Update skills/_usage/openclaw-update/[DATE].json
   - status: "success" or "failed"
   - endTime, durationSeconds, updateAvailable: true/false

## Feedback
After each run, note: skills/_feedback/openclaw-update/[DATE].md
- What worked
- What didn't
- Suggestion for improvement
