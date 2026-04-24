# Projects

The document hub for all domains. Each folder here represents a distinct area of work: a side project, a job function, a life domain, or the meta-system itself (`personal-os/`).

## Convention

- Every domain has an `overview.md` — one-page summary of what the domain is, current state, and key links
- A topic starts as a single `.md` file (e.g. `topic-name.md`)
- When it grows, it becomes a folder with multiple docs (e.g. `topic-name/strategy.md`, `plan.md`)
- No empty scaffolding — structure emerges from content

## Standard subfolders (grow as needed)

- `ideas/` — domain-level idea crystallization. `ideas.md` is the default file; individual `{topic}.md` files are graduated threads ready for spec. `ideas/archive/` holds immutable provenance snapshots.
- `reference/` — stable, factual current-state docs specific to the domain. Indexed in top-level `INDEX.md`.

## The meta-domain

`personal-os/` is itself a domain. It holds the system's cross-domain idea threads (`idea-threads.md`), architectural decisions about how the folders work, and meta-level ideation. Treat it like any other project — overview, ideas, optional reference.

## Starting a new project

```
mkdir projects/my-project
echo "# My Project\n\n..." > projects/my-project/overview.md
```

Grow `ideas/`, `reference/`, subfolders as density warrants. See `example-project/` for the shape.
