---
name: code-review
description: Reviews a working tree or proposed diff for correctness, security, regressions, reliability, and maintainability. Use for review or audit requests; do not modify files unless explicitly asked to fix findings.
---

# Code Review

## Goal
Find actionable defects in the requested change, not stylistic preferences.

## Procedure
1. Inspect `git status` and the exact diff; identify the intended change.
2. Read enough surrounding code to understand contracts and call paths.
3. Check correctness, input validation, authorization, data handling, error paths, compatibility, and tests as relevant.
4. Verify each suspected finding against code or a reproducible case.
5. Report findings ordered by severity with file and line references.
6. State important areas not checked.

## Severity
- Critical: likely severe security/data loss or system-wide failure.
- High: major user-facing failure or exploitable weakness.
- Medium: meaningful defect under specific conditions.
- Low: limited impact defect.
Do not inflate severity.

## Constraints
- Do not edit files during review unless asked.
- Do not report speculative concerns as confirmed defects.
- Avoid generic advice and unsupported claims.
- Do not review unrelated pre-existing code unless it directly affects the change.

## Output
For each finding: severity, location, condition, impact, and concise rationale.
If none: state "No actionable findings identified" and describe review scope. Do not imply proof of absence of defects.
