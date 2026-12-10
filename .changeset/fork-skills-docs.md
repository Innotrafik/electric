---
'@electric-sql/client': patch
'@electric-sql/y-electric': patch
---

Point the bundled skills at the docs in `docs/sync`, remove the Electric Cloud instructions, and move the `type`, `library` and `library_version` skill fields under `metadata`, as the current `@tanstack/intent` spec requires.
