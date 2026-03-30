# Skill Review — Meta-Skill

## Purpose
Reviews skill execution logs, identifies patterns, and improves skills automatically.

## Trigger
Weekly (Saturdays 10am) OR when manually invoked.

## Workflow

1. **Scan Usage Logs** — Read skills/_usage/*/[date].json for all skills

2. **Analyze Each Skill**
   - Success/fail rate
   - Average duration
   - Common error patterns
   - Missing edge cases

3. **Check Feedback** — Read skills/_feedback/*.md for human notes

4. **Update Skills**
   - If errors found → add error handling to SKILL.md
   - If missing cases → update workflow steps
   - Increment version number
   - Log change to skills/_registry/changelog.md

5. **Generate Report**
   - Skills reviewed
   - Changes made
   - New skills suggested
   - Issues to watch

## Output
- Updated SKILL.md files (if needed)
- Report to knowledge/daily/[date].md
- Changelog entry in _registry/changelog.md
