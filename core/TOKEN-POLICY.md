# Token and Context Policy

## Default
- Do not preload all skills or references.
- Select one primary skill; add a second only when the task genuinely spans both.
- Read only the relevant section/file, not every reference in a folder.
- Prefer concise structured notes over repeated narrative summaries.

## Project context
- Check `.agent-context/PROJECT.md` if present.
- Treat it as a navigation aid, not unquestionable truth; verify details that affect the change.
- Update only facts made stale by the current work.
- Do not store raw logs, full source files, secrets, credentials, or transient chat history.

## Scripts versus reasoning
- Use deterministic scripts for repeatable scans, formatting, validation, and metadata checks.
- Use the agent for interpretation, trade-offs, debugging hypotheses, and non-deterministic decisions.
- Do not create a script when a one-line command is simpler.
- Scripts must have clear inputs, safe defaults, and visible errors.

## Quality floor
Token reduction must never mean skipping relevant source inspection, tests, security checks, or review.
Run targeted checks first; expand checks when the change is broad or risk warrants it.
