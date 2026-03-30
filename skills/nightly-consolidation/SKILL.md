# Nightly Memory Consolidation Skill

## Trigger
When cron fires (daily 2 AM PT).

## Workflow

1. **Log Start**
   - Write skills/_usage/nightly-consolidation/[DATE].json
   - Fields: startTime, status: "running"

2. **Check Yesterday's Memory**
   - If memory/[YESTERDAY].md exists, process it

3. **Consolidate to PARA**
   - Extract projects → knowledge/projects/
   - Extract areas → knowledge/areas/
   - Extract resources → knowledge/resources/
   - Move to knowledge/archives/daily-[YEAR-MONTH].md

4. **Update Daily Note**
   - If knowledge/daily/[YESTERDAY].md exists, move to archives/

5. **Create Tomorrow's Note**
   - From knowledge/daily-template.md
   - Save as knowledge/daily/[TOMORROW].md

6. **Update Summary** — Touch knowledge/SUMMARY.md timestamp

7. **Prune** — Remove knowledge/daily/*.md older than 30 days

8. **Log End**
   - Update skills/_usage/nightly-consolidation/[DATE].json
   - status: "success" or "failed"
   - endTime, durationSeconds, filesProcessed

## Feedback
After each run, note: skills/_feedback/nightly-consolidation/[DATE].md
- What worked
- What didn't
- Suggestion for improvement
