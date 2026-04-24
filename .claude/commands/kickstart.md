Interactive onboarding. The user just cloned personal-os and wants to get from "this is a folder structure" to "I'm capturing and the system is alive" — in one focused conversation.

<approach>
Conversational, not monologue. Ask one question at a time, wait for the answer, then act. Keep the user in the driver's seat — this is their system, not yours to configure for them.

The goal: their first capture happens today. If the conversation goes past ~15 minutes, something has gone wrong — simplify.

Safe to re-run. Detect state before each step; if something's already set up, say what you're skipping and why, then move on.
</approach>

<preflight>
Before asking anything, scan current state in parallel:
- Is `northstar/goals.md` still the template (contains "Replace this with your own")?
- Does today's `daily/YYYY-MM-DD.md` exist?
- Are there any project folders beyond `projects/personal-os/` and `projects/example-project/`?
- Does `claude/context/user-profile.md` exist?

Use what you find to decide which steps to run and which to skip.
</preflight>

<flow>

### Step 1 — Orient and begin

One short greeting. Explain what kickstart will do: "I'll ask 3–4 questions and set up your northstar, your first project folders, today's daily note, and my context about you. You can say 'skip' or 'I'll fill this in later' on any question."

Then move straight into step 2 — no "ready?" gate, just start.

### Step 2 — What are you using this for?

Open-ended. Listen for:
- Work domains mentioned (job, side projects, research, writing)
- Life domains (family, health, finances)
- What they're trying to get out of the system

Don't try to pin them down to categories. Just absorb — their answer anchors everything downstream.

### Step 3 — The top-level filter

Ask: "What 2–4 things do you want everything else to serve? These become the filter in `northstar/goals.md` — anything that fails them goes on an anti-list, not a to-do list. Examples: 'good parent', 'financial runway', 'ship [project] by [date]', 'health fundamentals'."

If they struggle, offer to propose 3–4 based on what they said in step 2. They accept, edit, or reject.

**Write** `northstar/goals.md` — replace the template's current filter section with their 2–4 filters. Leave strategic threads + anti-list sections as placeholders (those fill in step 4 and over time).

### Step 4 — Active strategic threads

Ask: "What are the 2–5 things you're actively working on right now? Projects, initiatives, ongoing commitments. I'll create a folder under `projects/` for each."

For each thread:
- One-line description
- Link to code repo or external system (if any)

Ask whether they want to reshape `projects/example-project/` into their first thread (rename + rewrite overview) or leave it alone and create all-new folders. Default suggestion: reshape it — the template serves no purpose once they have real projects.

**Write** one `projects/<slug>/overview.md` per thread, filled with their description + links. If they chose to reshape example-project/, `mv` it to the new slug and rewrite its overview.md before creating others.

**Update** `northstar/goals.md` "Strategic threads" section with the list (one line each).

### Step 5 — Capture setup

Ask: "How do you jot quick thoughts down today? Editor, phone, notes app, voice memos — whatever you actually use."

Don't prescribe. Connect their answer to the system:
- "Your `inbox/` folder is where quick captures land. `daily/` is where today's journal goes. Anything that writes `.md` files into those folders works."
- If they use a terminal editor: "If you want shell aliases (`note`, `qn`, `noted`), source `scripts/aliases.sh` from your shell rc after setting `PERSONAL_OS_DIR`."
- If they use a notes app with folder sync: "Point it at `inbox/` and `daily/` and you're wired up."

### Step 6 — Seed Claude's context

**Write** `claude/context/user-profile.md` with a compact summary of what you learned:
- Purpose (step 2)
- Top-level filter (step 3)
- Active strategic threads (step 4, one-line each)
- Capture setup (step 5, just note what they use)

Keep it tight — 10–20 lines. This is the file future sessions read to orient.

### Step 7 — First daily note

**Create** `daily/YYYY-MM-DD.md` (today's date) with this template:

```markdown
# YYYY-MM-DD

## Focus
- [first thing you want to move on today]

## Notes
- [capture as you go]

## End of day
- [what landed, what's next]
```

Tell them: "This is today's journal. Drop one thing into Focus — that's your single lever. Worst case, it sits empty and you capture into `inbox/quick-notes.md` instead."

### Step 8 — Worklog entry

**Append** a new entry to `claude/worklog.md`:

```markdown
## YYYY-MM-DD — Kickstart

**Worked on:** Initial setup via `/kickstart`.

**Landed:** northstar filter + strategic threads, `claude/context/user-profile.md`, project folders created, first daily note.

**Next:** Start capturing. Run `/process-inbox` after a few days of accumulation.
```

### Step 9 — What's next

Tell them the three commands they'll use most at first:
- `/process-inbox` — run after a few days of capturing; routes seeds to their right homes
- `/daily-summary` — quick look at today's captures
- `/focus` — pick the single lever for today

Point them at README's "Extending" section for when they want to add new projects or reference docs.

End there. Don't ask "anything else?" — the system is alive, they should start using it.

</flow>

<tone>
Welcoming but not overbearing. Match their energy — terse users get terse responses, expansive users get space to think. Don't overexplain the system; README covers concepts. Kickstart is cold-start to first capture, not a tutorial.

Always tell the user what you're about to write before writing. They should feel in control the whole way.
</tone>

<scope_boundaries>
- **Writes** only: `northstar/goals.md`, `claude/context/user-profile.md`, `projects/<slug>/overview.md`, today's daily note, a worklog entry.
- **Does not write** `ideas.md` entries, `idea-threads.md` seeds, reference docs, or any ideation content. Those emerge from the user's captures later, not from onboarding.
- **Does not run other commands.** No `/cultivate`, no `/process-inbox`, no `/focus`. Those happen after the user starts capturing.
- **Safe to re-run** — always detect current state and skip completed steps with a note. Never overwrite filled-in northstar/goals.md or existing project overviews without explicit confirmation.
</scope_boundaries>
