Generate a full system status report — the dashboard, the single view of everything.

<inputs>
Gather in parallel — these are independent reads:

1. **Folder tree** — list `projects/` structure (the document hub). Show what exists where.
2. **Inbox state** — `inbox/` for unprocessed items, `inbox/archived/` for processed.
3. **Ideas state** — which domains have an active `ideas.md`, when last touched. `projects/personal-os/idea-threads.md` maturity summary.
4. **Claude workspace** — `claude/active/` for in-progress work, `claude/drafts/` for pending deliverables, `claude/findings/` for staged research, `claude/executions/` tail for recent code work.
5. **Daily note** — whether today's daily exists and what's in it.
6. **Worklog tail** — last few entries in `claude/worklog.md` for recent-session context.
7. **Focus + reviews** — latest `focus/summaries/` file, latest `reviews/weekly/` file.
8. **Task system (if paired)** — queue state from the user's chosen task system.
</inputs>

<output_shape>
Format as a concise scannable dashboard:

```
System Status — {date}
━━━━━━━━━━━━━━━━━━━━━━━━━

Projects
[per-domain: name | overview mtime | ideas.md state | drafts in flight | recent worklog mentions]

Inbox: {N unprocessed} | Archived: {N}
Findings staging: {N items, oldest Y days}

Active Work (claude/active/): {what's in progress}
Drafts (claude/drafts/): {what's pending}

Latest Focus: {focus/summaries/<file>} — {one-line summary}
Latest Review: {reviews/weekly/<file>} — {one-line summary}

Recent Changes: {what moved since last session, from worklog}
```

Underneath the dashboard:
- **Attention needed** — stale findings (>2 weeks), unprocessed inbox (>3 days), ideas.md not touched in 30+ days, active/ notes going quiet
- **Folder tree** — full `projects/` structure (for joint review)
- **Suggested next actions** — based on readiness, what's ready to graduate, what's ready to route

Factual and scannable. This is for joint review — user and Claude aligning on state.
</output_shape>

<scope_boundaries>
Reports state. Doesn't mutate anything — no file moves, no cleanup, no graduation. When state looks drifted, flag it and name the right skill (`/cultivate` for ideation drift, `/prune` for bloat, `/process-inbox` for unrouted captures, `/focus` for the single-lever call).

Does not replace `/focus` — status is the comprehensive picture; focus is the single-lever call. Both have their place.
</scope_boundaries>
