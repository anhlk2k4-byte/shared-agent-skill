# Repository Agent Instructions

## Working principles
- Inspect relevant code before editing; keep changes scoped.
- Follow existing architecture, naming, formatting, and test conventions.
- Do not invent APIs or claim checks passed without running them.
- Do not overwrite user changes or expose secrets.
- Ask before destructive, irreversible, external, or costly operations.

## Skill routing
- Unfamiliar or stale project context: `project-analyzer`
- Feature or bounded implementation: `coding`
- Reproducible defect or failing test: `debugging`
- Diff audit without edits: `code-review`
- Repeatable developer process: `automation`
- Technical investigation or comparison: `research`

Use the smallest relevant skill set. Do not read all skills at task start.

## Context
- Check `.agent-context/PROJECT.md` when present.
- Treat it as a navigation aid; verify material facts against source.
- Read references only when needed.
- Update only durable facts made stale by the work.

## Completion
Report result, files changed, checks actually run, and remaining risks.
