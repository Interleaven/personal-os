The job is to pick the ONE thing that, if it lands today, opens the most downstream work. Not a queue dump. Not "what's due." The unblocking lever.

<core_question>
If this one thing lands today, what opens up downstream?
</core_question>

Load-bearing beats urgent. A stalled thread that unblocks nothing loses to a just-crystallized thread whose next step unlocks a spec, three connected ideas, or a foundational primitive.

<inputs>
Read before deciding. These are independent reads — fan them out in parallel:

- Latest file in `focus/summaries/` — previous focus; has the picture shifted?
- `daily/` last 1–2 entries — what the user said mattered, what's live in their head
- `claude/worklog.md` tail — recent-session trajectory, what was just worked, what landed or stalled
- `claude/active/` — what's in motion right now (working notes on in-progress work)
- `claude/drafts/` — deliverables mid-flight; what's close to shipping?
- `claude/findings/` — research staged but not yet routed (a finding ready to promote may itself be the lever)
- `projects/personal-os/idea-threads.md` — threads marked "ready to spec" or "crystallizing" with a real path today
- `projects/{domain}/ideas/ideas.md` — domain-level crystallization signals
- `northstar/goals.md` (+ `northstar/human-os.md` if present) — the filter and the target
- The user's task system (if they use one) — obligations and stalls

If the user pairs this folder with a task system, scan its queue alongside file state. If not, file state IS the queue.
</inputs>

<lever_criteria>
Score candidates on these dimensions, in rough order:

1. **Downstream dependency weight** — how many other things unblock when this lands? Look for "blocked on…" language in ideation, threads marked "ready to spec pending X," specs that can't start until a foundation lands, findings that once promoted unlock multiple threads.
2. **Readiness** — brief written, research done, spec approved, dependencies resolved. A 30-minute execute-on-prepared-work beats a 3-hour "figure out the shape first" even with less downstream weight, because the first actually lands today.
3. **Load-bearing-ness** — is this foundation (schema, migration, primitive, protocol) that everything else sits on? Or a leaf feature? Foundation beats leaves at equal readiness.
4. **Actionable TODAY with current energy** — a week-long spec-shape isn't today's focus at 2pm on a tapped afternoon. Match the work to the runway available.
</lever_criteria>

<modifiers>
Applied AFTER the lever is picked — modifiers shape the recommendation, they don't replace the spine:

- **Real-world time-bounded commitments** — compliance-overdue, a person waiting, a family commitment, a contract deadline — can override the lever when the consequence of dropping them today is real (someone notices, something breaks). Past-due without consequence stays a modifier, not a lever-override.
- **Northstar filter** — anything that fails the user's canonical direction (see `northstar/goals.md`) goes to the anti-list, never primary.
- **Energy match** — peak-energy windows fit shaping, speccing, deep thinking. Mid-day fits execution on prepared work, organizing, mechanical cleanup. Taper windows fit light admin. Match primary to the current window; when mismatched, say so directly.
- **One primary.** Hedging with three primaries breaks the rule — the point of /focus is the single lever.
</modifiers>

<output_shape>
1. **Ground-truth corrections (if any).** Lead with these. "You think X is running; its most recent worklog entry is 3 days old — looks stalled." "Finding Y in claude/findings/ has been there for 2 weeks and is ready to promote." If there are no corrections, skip this section entirely — padding dilutes the signal.
2. **THE ONE THING.** Single sentence. Format: `[task/item] — [why it's the lever] — [what opens up when it lands].`
3. **Anti-list — what to say no to today.** Specific items that look like they want attention but aren't the lever. Name them and say why (stalled N days, not downstream-critical, shape-not-execute, wrong energy window). The anti-list is as load-bearing as the primary — the hardest part is dropping things.
4. **Secondary (0–2 items, parallel-compatible only).** Background work that can run alongside, delegation someone else can own while the user runs the primary. Label clearly as parallel.
5. **Quick wins (0–3 items, ≤2min).** Only when genuinely fast AND you're already oriented on the board. Don't-leave-on-the-floor cleanups.
6. **Energy call.** Is the current time-of-day right for the primary? Say so directly.
7. **What's shifted.** One line: has the unblocking picture changed since the last focus summary? If yes, why — specifically.
</output_shape>

<summary_writes>
Write a new `focus/summaries/YYYY-MM-DD-focus.md` (or `-<context>.md` for a specific trigger) when the unblocking picture has meaningfully shifted. Not every invocation warrants a new file.

Shift signals:
- A new load-bearing artifact materialized (fresh finding, new draft, spec approved, foundation complete)
- A thread crystallized to spec-ready
- Ground-truth correction exposed something silently stalled
- Previous focus is complete, abandoned, or superseded
- External event changed the picture (launch slipped, deadline surfaced, new commitment)

When nothing meaningfully shifted, say "no shift since [previous-summary-filename]" and skip the write.
</summary_writes>

<scope_boundaries>
What /focus does, and what it leaves alone:

- **Reads** ideation, daily notes, worklog, focus summaries, claude workspace. **Does not mutate** files — no reprioritization, no restructuring, no graduation. When something should change, say it; the user acts.
- **Does not edit** the daily note's Focus section directly — that's the user's territory.
- **Does not re-run** `/cultivate`, `/process-inbox`, or `/prune`. When the inbox is full or threads are drifting, flag it and name the right skill.
- **Surfaces only the lever and its antis.** A long focus recommendation is a broken one — ruthless brevity is the point.
</scope_boundaries>

<tone>
Direct. Terse. Make the call and explain it in one line; the user can redirect, they can't un-see a wishy-washy recommendation. Preserve the anti-list — that's the load-bearing part. No committee vote.
</tone>
