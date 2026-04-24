# System Index

The complete map. If it exists in this system, it's indexed here. `CLAUDE.md` tells you how to work. This tells you where everything is.

---

## Reference Docs — authoritative, factual, living

**Convention:** domain-specific reference lives under `projects/{domain}/reference/`. Cross-domain reference (spans multiple projects) lives at top-level `reference/`.

### Cross-Domain — `reference/`

*(No entries yet. Add a one-liner here for each doc you drop into `reference/`.)*

### Domain-Specific — `projects/{domain}/reference/`

*(No entries yet. As domains grow reference material, list them here grouped by domain.)*

---

## Ideation — germination → crystallization → graduation

### Cross-Domain
- `projects/personal-os/idea-threads.md` — all threads with maturity levels and cross-domain connections. The germination layer.

### Domain Ideas — `projects/{domain}/ideas/ideas.md`

*(No entries yet. When a domain has enough density to warrant an `ideas.md`, list it here.)*

### Graduated Idea Docs (standalone, living)

*(No entries yet. When an `ideas.md` section crystallizes and graduates to its own doc, list it here.)*

### Idea Archives (immutable provenance)

*(No entries yet. When a thread graduates, its accumulated density archives to `{domain}/ideas/archive/{slug}-history.md`.)*

---

## Claude's Workspace — `claude/`

- `worklog.md` — Session log (immutable, append-only)
- `active/` — Working notes on in-progress tasks (ephemeral)
- `findings/` — Research output staging area (promote or delete)
- `executions/` — Immutable per-task execution records from code agents
- `drafts/` — Deliverables in progress
- `context/` — Accumulated project understanding (living)

---

## Slash Commands — `.claude/commands/` + `.claude/skills/`

### Onboarding
- `/kickstart` — Interactive first-run setup: northstar filter, first project folders, capture setup, today's daily note. Safe to re-run.

### Project Commands (run from this folder)
- `/process-inbox` — Route inbox captures
- `/dump` — Break a pasted brain dump into seeds
- `/cultivate` — Periodic idea thread review, growth, gap detection
- `/prune` — Structural hygiene, graduation, archiving, thinning
- `/daily-summary` — Today's captures
- `/weekly-review` — 7-day pattern synthesis
- `/focus` — Pick today's one lever
- `/unstuck` — Trace goals → atomic keystone
- `/status` — Full system dashboard
- `/claude-status` — Worklog + recent-session context
- `/claude-context` — Project understanding summary
- `/claude-findings` — Findings triage
- `/northstar` — Goals and direction check

### Skills
- `/howie` — Deep research on external topics → structured reference doc

---

## Project Overviews

- `projects/personal-os/overview.md` — The meta-system
- `projects/example-project/overview.md` — Template for a new domain (delete or rename when you add real projects)

---

## How to maintain this index

- **Promote to reference** when a `claude/findings/` doc turns out to be stable, factual, external (a protocol spec, a shipped architecture, a canonical workflow). Move it to the appropriate `reference/` folder and add a line here. Delete the `findings/` copy.
- **Add entries** when new docs, commands, or graduated ideas are created
- **Keep one-liners** — if the description needs a paragraph, the doc itself should be clearer
- **Group by type** — reference, ideation, workspace, commands, projects
- **Refreshed during `/cultivate`** and `/prune`
- If it exists and isn't here, it's a gap
