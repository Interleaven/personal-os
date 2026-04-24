Periodic review of germinating idea threads across the system. The goal is to notice what's growing, what's stalling, and what's ready to act on — then keep the two-layer ideation system in sync.

Counterpart to `/prune`: cultivate grows, prune restructures. The split keeps growth and restructure from fighting each other inside one pass.

<inputs>
Read before assessing. These are independent reads — fan them out in parallel:

- `projects/personal-os/idea-threads.md` — current thread state and maturity levels
- Recent `daily/` notes (last 7 days) and any unprocessed `inbox/`
- Each active domain's `projects/{domain}/ideas/ideas.md`
- `claude/findings/` — staging-area items ready to promote or fold
- `claude/active/` and `claude/drafts/` — what's in motion right now
</inputs>

<method>
**Assess each thread.** Has new density accumulated since last cultivation? Have seeds matured enough to level up? Look for connections between threads newly visible in the density. Flag anything reaching "ready to spec."

**Catch gaps between layers.** Density flows down to domain `ideas.md` naturally during inbox processing and conversations — but things slip. Where `idea-threads.md` has density the domain `ideas.md` doesn't reflect, fill the gap now. When a domain has enough density to warrant an `ideas.md` and doesn't have one yet, create it — same thread format, naturally deeper.

**Check graduation readiness.** An `ideas.md` section with settled narrative and few open questions may be ready to graduate to a spec or pre-spec PRD. Flag it; leave the actual graduation work to `/prune`.

**Flag pruning candidates.** Bloated threads (>20 lines of domain-specific detail in `idea-threads.md`) and crystallized sections belong in `/prune`'s next run. Threads stalling 3+ cultivations are a user-decision moment — surface them: archive, merge, or keep watching.

**Triage findings/.** Glance at `claude/findings/`:
- Stable, factual, authoritative → promote to `reference/` (cross-domain) or `projects/{domain}/reference/` (domain-specific), add to `INDEX.md`
- Ideation output → fold into the relevant thread
- Historical → archive
- Superseded → delete (git carries history)

Findings is a staging area, not a terminal destination — nothing should sit there longer than ~2 cultivations.

**Refresh INDEX.md.** After any promotion, verify `INDEX.md` reflects the current reference catalog. Flag drift — docs in `reference/` not indexed, or index entries pointing to missing files.
</method>

<output>
Write a cultivation log entry in `idea-threads.md` and give a concise summary:
- Threads with new density or maturity changes
- Layer-gap fills (what flowed from threads → ideas.md, or new ideas.md created)
- Graduation candidates flagged for `/prune`
- Findings promotions / folds / archives / deletions
- INDEX drift repaired or flagged

Show growth, not just status. "This idea appeared 3 times across dumps X/Y/Z" carries more signal than "thread unchanged." The architecture emerges from accumulated density — call out when patterns are revealing themselves and a thread is ready to become actionable.
</output>

<scope_boundaries>
Cultivate grows. Pruning, graduation to standalone docs, and provenance-archiving live in `/prune`. This skill reads and surfaces; it doesn't restructure.

Standalone idea files remain the exception — reserved for super-technical pre-spec exploration. Most ideas stay as `ideas.md` sections until they graduate to specs.
</scope_boundaries>

<context>
**Two ideation layers:**
- `idea-threads.md` — cross-domain germination. Raw density, connections, maturity tracking.
- `projects/{domain}/ideas/ideas.md` — domain crystallization. Same thread format, naturally deeper. This is what downstream spec work reads.

**Reference is separate from ideation.** `reference/` and `projects/{domain}/reference/` (indexed in `INDEX.md`) answer "what IS this?" — authoritative, factual, living current-state. Ideation answers "what might we do?" Cultivation touches reference only during the findings triage step.
</context>
