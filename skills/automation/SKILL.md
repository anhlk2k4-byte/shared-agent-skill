---
name: automation
description: Designs or improves repeatable developer automation using existing shell, PowerShell, Python, or project tooling. Use for recurring deterministic tasks; do not automate destructive or external actions without explicit approval.
---

# Automation

## Goal
Turn a repeatable manual procedure into a safe, understandable, testable command.

## Procedure
1. Define trigger, inputs, outputs, failure modes, and users.
2. Search for existing scripts and project tools before adding new ones.
3. Choose the simplest runtime already available.
4. Validate inputs and use safe defaults.
5. Make operations idempotent where practical.
6. Add clear exit codes, actionable errors, and concise output.
7. Test success, invalid input, and safe failure paths.
8. Document invocation, prerequisites, and limitations.

## Constraints
- Never hardcode credentials or secrets.
- Do not delete, overwrite, publish, deploy, or incur costs without explicit approval.
- Avoid adding dependencies for trivial tasks.
- Avoid hidden network access or surprising side effects.
- Keep scripts readable and compatible with the declared shell/runtime.

## Done when
The task is reproducible, errors are visible, and destructive behavior is guarded.

## Report
Purpose, files, prerequisites, example command, test cases/results, and side effects.
