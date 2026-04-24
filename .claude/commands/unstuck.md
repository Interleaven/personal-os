The job is to trace from the user's biggest goals down to the specific atomic points currently jamming velocity — and name the one or two keystones that, when they crack, cascade the most motion across the system.

This is structural, not daily. `/focus` picks today's single lever from a known-active set. `/status` reports the dashboard. `/unstuck` asks: where is the whole system actually jammed, and what is the physical constraint holding the chain back?

<core_approach>
Start from the biggest goal, reason backwards through first principles, find the atomic constraint holding the chain back, then name it. When that constraint cracks, the next one surfaces — and the chain moves.

The trace shape:

```
Northstar (top-level filter from northstar/goals.md)
  → Strategic thread (an active initiative)
    → What must be true for it to advance another layer
      → What that depends on
        → Atomic keystone — concrete, resolvable, names a specific decision/spec/dispatch/dependency
```

A load-bearing constraint beats an urgent one. "N overdue items" is visible pressure; "the positioning decision blocking the GTM doc from graduating to a spec" is the keystone. Name the keystone.

Think carefully and from first principles. The queue is downstream evidence, not the starting point — working up from the queue produces symptom lists, not root names.
</core_approach>

<inputs>
Read in parallel. These are independent:

- `northstar/goals.md` (+ `northstar/human-os.md` if present) — the filter and the target
- `projects/{domain}/overview.md` for each active domain — strategic state per thread
- `projects/personal-os/idea-threads.md` — cross-domain germination, especially "crystallizing" and "ready to spec" threads
- `projects/{domain}/ideas/ideas.md` — domain-level crystallization
- `focus/summaries/` (latest 1–2) — previous lever picks; what did the last trace name
- `claude/worklog.md` tail — recent-session trajectory and what was just worked
- `claude/findings/` — research staged but not yet routed to reference or ideation
- `claude/drafts/` — deliverables mid-flight
- `claude/active/` — work in motion (which may be stalled)
- `daily/` last 2–3 entries — what's live in the user's head, what they just said mattered
- The user's task system (if paired) — explicit queue state and dependency links
</inputs>

<trace_methodology>
Top-down. The atomic keystone lives at the bottom of the chain; the chain starts at northstar.

1. **Anchor the big picture.** From northstar + current strategic state in domain overviews, name the 3–5 active threads right now. Use the actual state at read-time — priorities shift.

2. **For each thread, drill the chain.** Ask "what must be true for this to move to the next layer?" and keep drilling until you hit something concrete, atomic, and resolvable. If the answer is vague ("needs traction," "more polish"), you haven't drilled deep enough.

3. **Find the atomic blocker.** The thing at the bottom of the chain is the keystone. It's often NOT on the task list — it can be a decision unmade, a prerequisite not yet recognized as a prerequisite, a finding in `claude/findings/` never routed, an `ideas.md` thread crystallized enough to spec but no spec started, a draft in `claude/drafts/` waiting on a single resolution.

4. **Scan for silence.** Some blockers don't surface in the queue:
   - Stalled active/ notes — `claude/active/` entries with no recent updates, quietly abandoned
   - Deferred decisions — "we'll figure this out at spec time" and spec time is now
   - Ungraduated threads — `idea-threads.md` entries marked "ready to spec" with no downstream action
   - Unrouted findings — `claude/findings/` entries that should be promoted to reference or folded into ideation
   - Misaligned priority — latest note in `northstar/goals.md` or recent daily entries contradict what active work is optimizing for

5. **Distinguish symptom from root.** An overdue item is often overdue because the real blocker sits upstream of it. Name the root, not the symptom. The overdueness is diagnostic, not the target.

Slippage signs — starting from the queue and filtering up, listing urgent items by due date, picking three keystones to hedge, naming a theme ("needs momentum") instead of a concrete atomic unblock — are cues you've slipped off the trace. Restart from northstar.
</trace_methodology>

<output_shape>
1. **The cut.** One sentence. Format: `[Thread] is the constraint right now; [specific atomic keystone] is what cracks it. Everything else is noise until this moves.` If two chains are genuinely independent (no shared upstream keystone), name both — otherwise one.

2. **The trace.** Show the chain explicitly so the reader can follow it in one pass:

   ```
   Northstar: [top-level filter]
     → Thread: [active initiative]
       → Needs: [what must be true for it to advance]
         → Needs: [what that depends on]
           → Keystone: [the concrete atomic unblock]
   ```

   Written trace, one layer per line. If a layer is ambiguous, say so — "unclear whether X or Y is the next layer; need to resolve before drilling further."

3. **Silent blockers.** Load-bearing things not visible on the surface queue. For each: name it, what it's blocking, and the specific next action to surface it. Keep this section only as long as the findings justify — no padding.

4. **Anti-work.** What's consuming velocity without moving any strategic thread. Name specific items or patterns and say which thread they're NOT advancing. This is half the value — the hardest part isn't finding what to do, it's naming what to drop.

5. **Downstream cascade.** If the keystone cracks, what unlocks? List 3–5 concrete things that become actionable. This makes the keystone's weight visible and verifies the call — if the cascade list is thin, the keystone isn't really load-bearing.

6. **Readiness.** Is the keystone something the user can act on directly, or does it need shaping first? If shaping is needed, name what kind of shaping (deeper research, a spec, a decision) and what would produce it. Match to energy window.
</output_shape>

<scope_boundaries>
- **Reads** northstar, projects, ideation, claude workspace, daily notes. Surfaces the trace and the keystone. Does not mutate anything — no file moves, no writes. The user acts.
- **Does not replace `/focus`.** `/focus` picks today's single lever given current energy and a known-active set. `/unstuck` diagnoses structural velocity — what's jamming the system across days/weeks, including things that haven't been started yet.
- **Does not replace `/status`.** `/status` is the dashboard (what exists, what's open). `/unstuck` is the diagnosis (where the chain is broken).
- **Names the keystone concretely.** "Project X needs traction" is a theme, not a keystone. "The Project X positioning doc has an open question between two approaches that blocks the GTM spec" is a keystone.
</scope_boundaries>

<tone>
First-principles. Name roots, not symptoms. Full trace, terse prose. When the picture is ambiguous, say so directly — an honest "I can't locate the keystone without resolving [specific upstream question]" beats a confident vague answer. One keystone, explained, with its cascade — not a committee vote.
</tone>
