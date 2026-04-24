Read everything in `inbox/` and recent `daily/` notes. Each item is a seed — a living thought with connections to other thoughts across the system. Thread each seed where it belongs.

The value is in how seeds connect, not just where they get filed. A thought that shows up three times across dumps X/Y/Z carries more signal than the same thought filed once. Show the growth when reporting — atomization into isolated files loses the connections that matter.

<routing>
- Domain-specific ideas → `projects/{domain}/ideas/` (the forming place)
- Cross-domain ideas → `projects/personal-os/idea-threads.md` (cross-domain germination layer)
- Goals / vision / direction → `northstar/`
- Lasting reference (factual, authoritative) → `reference/` (cross-domain) or `projects/{domain}/reference/` (domain-specific). Add to `INDEX.md`.
- Clear action items → the user's task system of choice (this system is task-system-agnostic)
</routing>

<method>
Thread each seed to its right home. When a seed connects to an existing thread in `idea-threads.md`, a domain `ideas.md` section, or both — add to those threads directly. When an obvious downstream connection is visible, complete the thought in the same pass; deferring it to a future `/cultivate` drops signal.

Seeds can mature threads. A third sighting of a recurring pattern levels the thread's maturity marker — note those changes.

Preserve the author's voice. Seeds read as raw captures; polishing them into PRDs during routing loses the texture that makes re-reading useful later.

Archive processed inbox items to `inbox/archived/`.
</method>

<context>
- Little thoughts often matter most — early signals of germinating ideas. One-liners count.
- When a seed names a cross-project dependency, record the connection explicitly in the thread — those are high-signal for later `/cultivate` and `/prune` passes.
</context>

<output>
Summarize:
- What moved where (seeds → threads, new threads created, actions filed)
- Which threads gained density or maturity
- Cross-project connections that surfaced
- Anything ambiguous left in place pending the user's call
</output>

<scope_boundaries>
Process-inbox routes. Restructuring belongs to `/prune`; weekly pattern synthesis belongs to `/weekly-review`.

`daily/` and `inbox/` items are immutable raw captures — processing flows INTO new locations, the source stays untouched.
</scope_boundaries>
