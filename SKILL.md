# SKILL.md — Weekly X Post Drafts

## Workflow: Draft X Posts for Timothy

Read `agents/researcher/SOUL.md` before starting.

## Schedule
Sunday 7 PM PT (America/Los_Angeles)

## Context
- User: Timothy Trissel, Sparks NV (PT)
- Topics: AI tools, tech trends, automation, productivity, behind-the-scenes
- Tone: Direct, conversational, hook-first, ends with question/CTA
- Platform: X/Twitter (280 chars max)
- Include 1-2 relevant article/resource links per batch

## Posting Schedule (PT)
- Mon 5:00 AM
- Tue 5:00 AM + 1:00 PM
- Wed 6:00 AM + 12:00 PM
- Thu 5:00 AM + 12:00 PM + 3:30 PM + 6:30 PM

## Process
1. Spawn Writer subagent with the week's topic context
2. Writer drafts all posts per schedule
3. Writer verifies all links (web_fetch, 200 status required)
4. Deliver drafts to user for approval
5. On approval, schedule via opentweet_create_tweet

## Deliverable
Full batch of drafted posts, each tagged with scheduled day/time (PT), ready for review