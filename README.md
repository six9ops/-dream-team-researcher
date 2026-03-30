# Dream Team — Researcher Agent

Autonomous research agent with persistent memory and self-improving skills.

## Structure

```
skills/               # Auto-improving skill system
  _registry/          # Skill registry + changelog
  _usage/             # Execution logs
  _feedback/          # Human feedback
  _templates/         # Templates
  morning-briefing/    # Daily 8 AM
  weekly-x-drafts/     # Sundays 7 PM
  nightly-consolidation/ # Daily 2 AM
  openclaw-update/     # Mondays 9 AM
  skill-review/        # Saturdays 10 AM (meta-skill)

crons/               # Cron scripts (scheduling only)
knowledge/           # PARA memory system
memory/              # Daily session notes
```

## Skills System

Each skill has:
- SKILL.md — workflow + logic
- _usage/ — execution logs
- _feedback/ — human notes

Skill-review meta-skill runs weekly to improve other skills based on usage patterns.

## Crons

All crons reference skills (not inline logic). Max 20 lines. First line = skill path.

## Setup

Skills auto-populate from crons. See _registry/registry.json for all skills.
