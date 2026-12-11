---
name: debugging
description: Investigates reproducible bugs, runtime errors, failing tests, and unexpected behavior; establishes a root cause before applying a minimal fix. Use for defect diagnosis, not ordinary feature implementation.
---

# Debugging

## Goal
Find and verify the cause; do not treat symptoms as the cause.

## Procedure
1. Capture exact error, expected behavior, actual behavior, and reproduction steps.
2. Reproduce safely where possible; preserve useful failure evidence.
3. Trace the failing path through relevant logs, tests, and source.
4. Form a hypothesis and identify evidence that would confirm or reject it.
5. Verify the hypothesis with a focused test, trace, or minimal experiment.
6. If a fix is requested, make the smallest correction and add a regression test.
7. Run the failing test and relevant neighboring checks.
8. Inspect the final diff.

## Constraints
- Do not guess when evidence is insufficient.
- Do not silence exceptions, weaken assertions, or skip tests merely to make a run green.
- Do not alter unrelated behavior.
- Do not expose secrets contained in logs or environment output.
- Ask before destructive or irreversible diagnostic steps.

## Done when
The cause is evidence-backed, or the missing evidence is clearly stated. If fixed, a regression check demonstrates the intended behavior.

## Report
Problem, reproduction, root cause/evidence, fix (if any), tests and remaining uncertainty.
