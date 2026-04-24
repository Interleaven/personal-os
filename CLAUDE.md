# Personal Knowledge System

Your personal folder for organizing life, goals, and side work. Claude operates as a first-class partner here with its own workspace.

## Folder Structure
- `daily/` — daily journal notes (YYYY-MM-DD.md format). **Immutable** — raw captures, never edited once written.
- `inbox/` — unsorted captures, quick notes, brain dumps. **Immutable** — process into the right folders, don't edit in place.
- `northstar/` — goals, vision, milestones, life direction
- `projects/` — **the document hub** for all domains (see below)
- `reference/` — **cross-domain reference material** (authoritative, living, factual). Domain-specific reference lives under `projects/{domain}/reference/`. See `INDEX.md` for the full catalog.
- `INDEX.md` — catalog of all reference pages across the system
- `focus/` — distillation surface for "where is attention right now" across the whole folder. Written when synthesis arises naturally (post-process-inbox, post-cultivate, major shifts). `focus/summaries/` holds dated snapshots.
- `reviews/` — periodic retrospective synthesis (distinct from `focus/`, which is forward-looking). `reviews/weekly/` holds dated weekly-review snapshots. **Immutable** — each review is a frozen snapshot of that period's pattern-detection; future retrospectives are new entries, not edits.
- `claude/` — Claude's workspace (see below)

## Three-Tier Content Model
- **Raw** (immutable) — `daily/`, `inbox/`, `claude/worklog.md`, `focus/summaries/`, `reviews/weekly/`. Chronology is the meaning. Never edit past entries.
- **Ideation** (evolving) — `projects/{domain}/ideas/`, cross-domain `projects/personal-os/idea-threads.md`. Your thinking, proposals, cultivation. Answers "what might we do?"
- **Reference** (living, factual) — `reference/` (top-level) + `projects/{domain}/reference/`. Stable current-state docs. Answers "what IS this?" Findings get promoted here when they prove stable. Indexed in `INDEX.md`.

## Projects Structure (projects/)
Each domain has a folder. Files grow into sub-folders when they need to.

### Convention
- Every domain has an `overview.md`
- A topic starts as a single `.md` file (e.g. `topic-name.md`)
- When it grows, it becomes a folder with multiple docs (e.g. `topic-name/strategy.md`, `plan.md`)
- No empty scaffolding — structure emerges from content
- `projects/personal-os/` is the meta-domain — the system itself, how it's evolving, cross-domain idea threads

## Claude's Workspace (claude/)
- `worklog.md` — session log, append every session (immutable — never edit past entries)
- `active/` — working notes on in-progress tasks (ephemeral)
- `findings/` — **staging area** for research outputs. Not a terminal destination. Findings get triaged: promoted to `reference/` if stable/factual, folded into `ideas/` if they're ideation, archived if historical, deleted if superseded.
- `executions/` — **immutable execution records** from code agents: per-task summaries of what was built (changes made, key decisions, files modified, commit refs). Never edited — snapshot of that execution.
- `drafts/` — deliverables in progress (marketing pieces, PRDs, specs)
- `context/` — accumulated understanding of each project/codebase (living)

### Claude's Workflow
1. At session start: read `claude/worklog.md` to pick up where you left off
2. While working on a topic: create `claude/active/{slug}.md` to hold working notes
3. When done: write to `claude/findings/` if it's research output, append a `claude/worklog.md` entry
4. Always: update `claude/context/` files as you learn new things about projects
5. Periodically (during `/cultivate`): triage `claude/findings/` — promote stable ones to `reference/` and update `INDEX.md`

## The Flow: Capture → Organize → Plan → Execute
```
Daily/Inbox capture
  → Claude processes (/process-inbox or /dump)
    → idea-threads.md (cross-domain germination)
    → projects/{domain}/ideas/ideas.md (domain crystallization)
      → Graduates to own doc: projects/{domain}/ideas/{topic}.md
        → Matures into spec → execution
```

### Graduation Convention
When a thread crystallizes enough to graduate from `idea-threads.md` or `ideas.md`:
1. Archive accumulated density to `{domain}/ideas/archive/{thread-slug}-history.md` — **immutable snapshot** of the thinking provenance
2. Thin the original entry to maturity + connections + pointer to graduated doc
3. The graduated doc (`{domain}/ideas/{topic}.md`) carries the living density forward
4. Provenance is always traceable in the archive file

## How to Process Notes
When asked to organize or process:
1. Read everything in `inbox/` and recent `daily/` notes
2. Extract distinct topics, action items, ideas, and reference material
3. Route to the right tier:
   - **Ideation** (evolving thinking, proposals) → `projects/personal-os/idea-threads.md` for cross-domain, `projects/{domain}/ideas/` for domain-specific
   - **Reference** (stable facts, authoritative current-state, external research) → `reference/` for cross-domain, `projects/{domain}/reference/` for domain-specific. Add to `INDEX.md`.
   - **Actions** → your task system of choice (this repo is task-system-agnostic)
4. Preserve the author's voice in ideation — don't over-formalize
5. Do NOT edit the raw capture (`daily/`/`inbox/`) — processing flows INTO new locations, the source stays immutable
6. After filing, summarize what was moved where

## Slash Commands
The `.claude/commands/` directory contains commands for running the system. Invoke them with `/command-name` in Claude Code. See `README.md` for the full command reference.
