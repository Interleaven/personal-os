Structural hygiene pass across the ideation system. The goal is to keep `idea-threads.md` and domain `ideas.md` thin and navigable — graduating mature density to standalone docs, archiving provenance, thinning entries to pointers.

Counterpart to `/cultivate`: cultivate grows, prune restructures.

Run periodically (monthly, or when threads feel heavy) or on demand when a specific area is ready to graduate.

<inputs>
Read before restructuring:

- `projects/personal-os/idea-threads.md` — scan for bloated threads (>20 lines of domain-specific detail is the rough bound; that density has outgrown the cross-domain layer)
- Each domain's `projects/{domain}/ideas/ideas.md` — scan for crystallized sections ready to graduate to their own doc
- Any standalone idea files — candidates for archive when absorbed into `ideas.md` or superseded by specs
</inputs>

<two_operations>

### Push-down (bloated but still developing)

For `idea-threads.md` entries carrying domain-specific detail where the thread is still actively developing — not ready to graduate. Density is live, just in the wrong layer. This is the most common prune operation.

1. **Identify domain-specific detail** in the idea-threads entry that belongs in `{domain}/ideas/ideas.md`
2. **Move it down** — add to the appropriate ideas.md section (create the section when needed)
3. **Thin the idea-threads entry** to cross-domain vision + maturity + connections + pointer to where depth now lives
4. **No archive** — density is still active, just relocated

### Graduation (crystallized, ready to become standalone)

For `ideas.md` sections that have crystallized — thinking is mature, few open questions remain, ready to become a spec or pre-spec PRD. Archive happens at graduation, not push-down.

**1. Archive provenance.**
Move accumulated density to `{domain}/ideas/archive/{thread-slug}-history.md`. Immutable snapshot — session-by-session thinking, seeds, open questions as they stood at graduation. Once written, stays untouched. When density lived in both `idea-threads.md` AND `ideas.md` with different provenance, create separate archives for each.

**2. Graduate to standalone doc.**
Create `{domain}/ideas/{topic}.md` as the living doc carrying density forward. Organized by topic, not chronologically — restructure into a coherent document:
- What's built vs what's next
- Open questions (carried forward, not lost)
- Related docs section pointing to archive, design docs, specs, execution summaries
- Maturity assessment

**3. Thin the originals.**
- `idea-threads.md` entry becomes: maturity + cross-domain connections + one-line summary + pointer to graduated doc. Target: ~10 lines.
- `ideas.md` section becomes: maturity + pointer to graduated doc + pointer to archive. Target: ~5 lines.

**4. Verify pointers.**
Every thinned entry should have a traceable path to full depth:
- Thin entry → graduated doc (living density)
- Thin entry → archive (provenance)
- Graduated doc → archive (own provenance)
- Graduated doc → related docs (design, specs, execution summaries)

No dead ends — anyone starting at any entry point can reach full depth.

</two_operations>

<other_checks>
- **Thread size scan** — flag `idea-threads.md` entries over ~20 lines of domain-specific detail. Candidates for thinning even when not graduating; the detail belongs in domain `ideas.md`, not the cross-domain layer.
- **ideas.md section size** — flag sections over ~30 lines. Candidates for graduation.
- **Stale standalone files** — `{domain}/ideas/` files absorbed into `ideas.md` or superseded by specs belong in archive or deletion.
- **Archive health** — verify `{domain}/ideas/archive/` files remain immutable (no mtime changes post-creation). Flag any that have been modified.
- **Pointer integrity** — spot-check thinned-entry pointers resolve to existing files. Flag broken references.
</other_checks>

<scope_boundaries>
What /prune does, and what it leaves alone:

- **Restructures**, doesn't grow. Thread-level density development belongs to `/cultivate`.
- **Graduates only crystallized work.** A section with many open questions or active accumulation stays with cultivate.
- **Archive files are immutable.** When information changes post-archive, the change lands in the graduated living doc — the archive stays frozen as the snapshot of the thinking at that moment.
- **Empty structure is not the goal.** Graduate when density warrants a standalone doc; speculative scaffolding makes the system harder to navigate.
</scope_boundaries>

<output>
Summarize what was pruned:
- Threads/sections graduated
- Archive files created
- Pointers verified
- Bloat candidates flagged for next pass
- Standalone files archived or deleted
- Broken references found
</output>
