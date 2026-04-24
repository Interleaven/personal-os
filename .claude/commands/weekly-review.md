Read daily notes, focus summaries, and worklog sessions from the past 7 days. Surface what accumulated density reveals that a single-day view can't see.

<inputs>
Fan out in parallel — these are independent reads:
- `daily/YYYY-MM-DD.md` entries from the window (may be sparse — don't assume density)
- `focus/summaries/*.md` from the window (forward-looking snapshots)
- `claude/worklog.md` sessions from the window (what shipped + session sentiment)
- `inbox/` captures (usually already processed; check anyway)
- Recent ideation file mtimes across `projects/*/ideas/` for signal on where crystallization landed
</inputs>

Summarize:
- **Themes** — what repeated, what patterns emerged from accumulated density
- **Northstar progress** — where the user moved, where they stalled
- **Unaddressed action items** — still floating after a week
- **Thinking patterns** — what the user has been turning over
- **Week-level pattern** — what's revealing itself that a single-day view can't see

<output>
Write to `reviews/weekly/YYYY-MM-DD-weekly.md` (today's date). Immutable once written — this is a chronological snapshot of the week's pattern-detection. Future retrospectives build on accumulated entries, not edits to past ones.
</output>

<scope_boundaries>
Synthesis, not filing — routing belongs to `/process-inbox`. Pattern-detection across 7 days, not a status roll-up — `/status` answers "current state of everything." Weekly review answers "what does the week reveal."
</scope_boundaries>
