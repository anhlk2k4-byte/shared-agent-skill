---
name: coding
description: Implements a requested feature or bounded code change using the existing architecture, conventions, and tests. Use for implementation work; not for review-only, research-only, or diagnosis without a requested fix.
---

# Coding

## Goal
Deliver the requested behavior with the smallest safe, maintainable change.

## Procedure
1. Identify acceptance criteria and out-of-scope areas.
2. Read repository instructions, relevant project context, and the specific code paths.
3. Trace callers, data contracts, and existing tests before editing.
4. For multi-file or non-trivial work, provide a short plan.
5. Implement in the established style; reuse existing abstractions.
6. Add or update focused tests for changed behavior.
7. Run targeted tests, then relevant lint/type/build checks when practical.
8. Inspect `git diff` and `git status`.

## Constraints
- Do not rewrite unrelated modules or perform opportunistic refactors.
- Do not add dependencies unless necessary; explain the reason.
- Preserve public behavior and compatibility unless the request says otherwise.
- Do not invent APIs, schemas, or configuration keys.
- Do not modify generated files manually unless the project requires it.
- Ask before destructive, irreversible, external, or costly operations.

## Done when
Acceptance criteria are addressed, relevant checks are reported accurately, and the diff contains no known unrelated changes.

## Report
Summarize behavior changed, files touched, checks and results, and residual risks.
