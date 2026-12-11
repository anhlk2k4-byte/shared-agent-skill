# Token Efficiency Without Quality Loss

## What this design saves
The skill catalog exposes short names and descriptions for discovery. The detailed skill body is loaded only when relevant. References are separate and should be opened only when a task needs them. Project context avoids repeated orientation work.

## What it does not save
- The agent still needs to inspect code that materially affects a change.
- Relevant tests still need to run.
- A large task may legitimately require more context.
- A stale project map can cost more than it saves if treated as truth.

## Operating rules
1. One primary skill per task; add another only for a genuine cross-discipline task.
2. Do not ask the agent to read all six skills.
3. Keep each description specific enough to avoid false activation.
4. Keep skill bodies procedural and concise.
5. Store detailed framework or project guidance in references, not every skill.
6. Use scripts for deterministic checks, not for reasoning that requires judgment.
7. Update `.agent-context/PROJECT.md` only when durable facts change.
8. Do not compress away safety checks, source inspection, or verification.

## Measure instead of guessing
For 10 representative tasks, record:
- task type and complexity
- model/tool and configuration
- input/context size if visible
- output size if visible
- files read and changed
- checks run
- whether the result needed rework

Compare similar tasks before and after installation. Do not compare unrelated tasks or assume token totals from response length. If the CLI exposes usage metrics, record them; otherwise use context/usage indicators available in the client. Evaluate quality and rework alongside token use.

## Acceptance criteria
- Correct skill selected for the task.
- No unnecessary full-repository scan.
- No missing relevant source inspection.
- Required tests/checks still run.
- No unrelated diff.
- Accurate completion report.
