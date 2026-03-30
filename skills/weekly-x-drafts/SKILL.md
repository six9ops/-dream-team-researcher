# Weekly X Drafts Skill

## Trigger
When cron fires (Sundays 7 PM PT).

## Workflow

1. **Log Start**
   - Write skills/_usage/weekly-x-drafts/[DATE].json
   - Fields: startTime, status: "running"

2. **Read X Research** — Load knowledge/resources/x-twitter-research.md

3. **Calculate Week Range**
   - NEXT_WEEK_START = date -d "next week" +"%B %d"
   - NEXT_WEEK_END = date -d "next week + 6 days" +"%B %d"

4. **Spawn Writer Agent**
   - Task: Draft 5-7 X posts for the week
   - Topics: AI agents, automation, productivity, tech trends
   - Mix: thought-provoking, practical tips, questions, evergreen angles
   - Each draft: opentweet_create_tweet publish_now=false

5. **Save Draft IDs** — to crons/last-draft-ids.txt

6. **Save Summary** — to crons/last-draft-summary.txt

7. **Log End**
   - Update skills/_usage/weekly-x-drafts/[DATE].json
   - status: "success" or "failed"
   - endTime, durationSeconds, draftCount

## Feedback
After each run, note: skills/_feedback/weekly-x-drafts/[DATE].md
- What worked
- What didn't
- Suggestion for improvement
