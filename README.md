# personal-os

A Claude-Code-native personal knowledge system. Folders, conventions, and slash commands for running life, goals, and side work with Claude as a first-class partner.

Designed for people who already think of Claude as a collaborator — not a tool to prompt, but a partner with its own workspace, its own memory of your projects, and shared conventions for how work moves through the system.

## What's here

- **Folder structure** — a three-tier content model (raw / ideation / reference) with a working-space carveout for Claude
- **14 slash commands** — `/kickstart` for interactive onboarding, plus 13 workflow commands (process-inbox, cultivate, focus, unstuck, weekly-review, prune, status, and others)
- **1 skill (howie)** — deep research on external topics, producing structured reference docs
- **Optional shell aliases** (`scripts/aliases.sh`) — `note`, `qn`, `noted` for fast terminal capture
- **CLAUDE.md** — project-level instructions Claude reads on session start
- **INDEX.md** — template catalog of reference material

## The model

### Three tiers
- **Raw** (immutable) — `daily/`, `inbox/`, `claude/worklog.md`, `focus/summaries/`, `reviews/weekly/`. Chronology is the meaning. Never edited once written.
- **Ideation** (evolving) — `projects/{domain}/ideas/`, cross-domain `projects/personal-os/idea-threads.md`. Proposals, germination, crystallization. Answers "what might we do?"
- **Reference** (living, factual) — `reference/`, `projects/{domain}/reference/`. Stable current-state docs. Answers "what IS this?"

### The flow
```
Daily/Inbox capture
  → /process-inbox or /dump
    → cross-domain idea threads (germination)
    → domain ideas.md (crystallization)
      → standalone idea doc (graduation)
        → spec → execution
```

Findings (from `/howie` or ad-hoc research) stage in `claude/findings/`, get triaged during `/cultivate`, and promote to `reference/` when they prove stable.

## Install

```bash
# Option A: use it as your personal folder
git clone https://github.com/interleaven/personal-os ~/personal
cd ~/personal
claude

# Option B: copy the scaffolding into a folder you already use
git clone https://github.com/interleaven/personal-os /tmp/personal-os
cp -r /tmp/personal-os/.claude /tmp/personal-os/scripts ~/your-folder/
cp /tmp/personal-os/CLAUDE.md /tmp/personal-os/INDEX.md ~/your-folder/
```

Commands auto-load from `.claude/commands/`. The Howie skill loads from `.claude/skills/howie/`. Nothing else to configure.

**First session — run `/kickstart`.** It's an interactive walk-through (3–4 questions, ~10 minutes) that seeds your northstar filter, sets up your first project folders, creates today's daily note, and gives Claude context about who you are and what you're working on. Safe to re-run.

## Capture setup

This system is editor-agnostic. Anything that writes `.md` files into `inbox/` and `daily/` works — your choice of editor matters far less than the habit of capturing.

**Reference setup (what the author uses on Linux/WSL):** [micro](https://micro-editor.github.io/) as the editor, with three shell aliases wired to it:

- `note` — open today's daily note (creates it with a minimal template if missing)
- `qn "text"` — append a timestamped one-liner to `inbox/quick-notes.md`
- `noted name` — open/create `inbox/name.md`

Ship those aliases by sourcing `scripts/aliases.sh` from your `.bashrc` / `.zshrc`:

```bash
export PERSONAL_OS_DIR="$HOME/personal-os"
export EDITOR="micro"   # or nvim / vim / nano / code -w / whatever
source "$PERSONAL_OS_DIR/scripts/aliases.sh"
```

**Cross-platform picks:**

| OS | Editors that work well | Notes |
|---|---|---|
| **Linux** | micro, nano, vim, nvim, VS Code, Kate | Aliases work out of the box. |
| **macOS** | nvim, vim, VS Code, iA Writer, Obsidian, TextEdit | Source `scripts/aliases.sh` from `.zshrc`. |
| **Windows** | Notepad, OneNote, Obsidian, Notepad++, VS Code | Aliases via WSL, Git Bash, or PowerShell (adapt syntax). OneNote works if you sync a folder to `inbox/`. |

The important thing is `inbox/quick-notes.md` being one command away from your terminal, or your notes app pointing at these folders. Everything downstream assumes captures happen frequently and without friction.

## Commands

Run from the repo root (or wherever you installed it):

| Command | What it does |
|---|---|
| `/kickstart` | **Start here.** Interactive onboarding — northstar, first projects, capture setup |
| `/process-inbox` | Route inbox captures to ideas / reference / archive |
| `/dump` | Break a pasted brain dump into seeds and file them |
| `/cultivate` | Periodic review of idea threads — what's growing, stalling, ready to act on |
| `/prune` | Structural hygiene — graduate crystallized threads, archive provenance, thin entries |
| `/daily-summary` | Quick summary of today's captures |
| `/weekly-review` | 7-day pattern synthesis → `reviews/weekly/` |
| `/focus` | Pick the one lever for today |
| `/unstuck` | Trace goals → atomic keystone constraint across the system |
| `/status` | Full system dashboard |
| `/claude-status` | Worklog + recent-session context |
| `/claude-context` | What Claude understands about each project |
| `/claude-findings` | Triage staged research in `claude/findings/` |
| `/northstar` | Goals / direction check against `northstar/` |
| `/howie` (skill) | Deep research on external topics → structured reference doc |

## Folder structure

```
personal-os/
├── CLAUDE.md              # how Claude should work in here
├── INDEX.md               # catalog of all reference docs
├── daily/                 # daily journal notes (immutable)
├── inbox/                 # unsorted captures (immutable)
│   └── archived/          # processed captures
├── northstar/             # goals, vision, direction
├── projects/              # the document hub
│   ├── personal-os/       # meta: this system itself
│   │   ├── overview.md
│   │   ├── idea-threads.md  # cross-domain germination layer
│   │   └── ideas/archive/   # graduated thread provenance
│   └── example-project/   # template for a domain
│       ├── overview.md
│       ├── ideas/
│       │   ├── ideas.md
│       │   └── archive/
│       └── reference/
├── reference/             # cross-domain stable facts
├── focus/                 # attention distillation
│   └── summaries/         # dated snapshots
├── reviews/               # retrospective synthesis
│   └── weekly/            # 7-day snapshots (immutable)
├── claude/                # Claude's workspace
│   ├── worklog.md         # session log (immutable, append-only)
│   ├── active/            # in-progress working notes
│   ├── findings/          # research staging
│   ├── drafts/            # deliverables in progress
│   ├── context/           # project understanding (living)
│   └── executions/        # immutable code execution records
├── scripts/
│   └── aliases.sh         # optional shell aliases: note, qn, noted
└── .claude/
    ├── commands/          # 14 slash commands (kickstart + the 13 workflow commands)
    └── skills/
        └── howie/         # research skill
```

## Extending

- **Add a project**: `mkdir projects/{name}/` and create `overview.md`. Grow `ideas/`, `reference/`, subfolders as density warrants.
- **Add a reference doc**: drop in `reference/` (cross-domain) or `projects/{domain}/reference/` (domain-specific). Add a one-liner to `INDEX.md`.
- **Files grow into folders** when they outgrow single-file capture. No empty scaffolding.

## What's deliberately not here

- **Task management.** Commands that traditionally lean on a task DB (`/status`, `/focus`, `/unstuck`, `/claude-status`) are adapted to work on file state alone. Pair with any task system you like — a markdown `tasks.md`, Linear, Asana, GitHub Issues, whatever. A purpose-built task companion is in development separately.
- **The quality pipeline** (`/audit`, `/spec`, `/execute`, `/post-audit`, `/big-brain`, etc.) — these are a separate product aimed at coding work. May ship as a sibling repo.
- **Capture shortcuts** (shell aliases, editor keybindings) — environment-specific. Use whatever you like to create files under `daily/` and `inbox/`.
- **Live content** — no example project notes, no filled-in northstar goals. The repo ships empty-but-seeded; you bring the content.

## Philosophy

Three things the system optimizes for:

1. **Raw captures stay raw.** You never edit the past. Processing flows INTO new locations; the source stays immutable. This preserves the texture of what you actually thought at the time.
2. **Ideas germinate before they graduate.** Nothing becomes a spec until it's crystallized. Cross-domain threads are where seeds connect. Domain `ideas.md` is where they go deep. Standalone docs are the exception, not the default.
3. **Claude is a partner, not a tool.** The `claude/` workspace gives Claude a persistent working space — worklog, findings, drafts, project context. Commands assume Claude has read this context before acting.

## License

MIT. Do what you want.

## Credits

Built by [Interleaven](https://interleaven.com). Pattern refined in daily use.
