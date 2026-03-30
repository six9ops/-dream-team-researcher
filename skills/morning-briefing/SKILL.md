# Morning Briefing Skill

## Trigger
When cron fires OR when Timothy asks for morning briefing.

## Workflow

1. **Log Start**
   - Write skills/_usage/morning-briefing/[DATE].json
   - Fields: startTime, status: "running"

2. **Weather** — Fetch wttr.in/Sparks,Nevada
   - Current conditions (temp, feels like, description)
   - High and low for the day
   - Brief forecast summary
   - Sunrise/sunset

3. **Calendar** — Run `gog calendar events --from ${DATE}T00:00:00 --to ${DATE}T23:59:59`

4. **Email** — Run `gog gmail search 'is:inbox newer_than:1d' --max 5`

5. **X Stats** — Run `opentweet_get_analytics type=overview`

6. **Pending Updates** — Check if /home/timmy/.openclaw/pending-update.md exists

7. **Format Briefing**
   - All temps in °F
   - Include high/low and forecast
   - Keep concise, actionable
   - Direct to Timothy via message tool

8. **Save Briefing** — Save to knowledge/daily/[DATE].md

9. **Log End**
   - Update skills/_usage/morning-briefing/[DATE].json
   - status: "success" or "failed"
   - endTime, durationSeconds, notes

## Feedback
After each run, note: skills/_feedback/morning-briefing/[DATE].md
- What worked
- What didn't
- Suggestion for improvement
