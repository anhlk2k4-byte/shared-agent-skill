---
name: project-analyzer
description: Maps an unfamiliar or changed codebase, identifies architecture, entry points, dependencies, conventions, and build/test commands. Use when project context is missing or materially outdated; do not perform a full rescan when a current map is sufficient.
---

# Project Analyzer

## Goal
Create a compact, evidence-based navigation map. Do not modify application source code.

## Procedure
1. Inspect repository root, git status, and applicable `AGENTS.md` files.
2. Check `.agent-context/PROJECT.md`; verify only information needed or suspected to be stale.
3. Inspect manifests, top-level directories, entry points, and relevant configuration.
4. Identify language/framework, runtime, major modules, data/API boundaries, test/lint/build commands.
5. Exclude dependency caches, build output, generated files, and vendored code unless relevant.
6. Create or update `.agent-context/PROJECT.md` using `templates/project-context.md` as a guide.
7. Mark uncertain or unverified claims.

## Constraints
- Do not recursively read every file.
- Prefer directory listings and targeted searches before opening files.
- Do not infer architecture solely from folder names.
- Do not modify source, dependencies, or configuration.
- Never include secrets, environment values, or large logs in the map.

## Done when
The map gives a developer enough orientation to find the relevant code and run basic checks. Report what was inspected and what remains unknown.
