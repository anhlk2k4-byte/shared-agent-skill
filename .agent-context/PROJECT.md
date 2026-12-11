# Project Map

Last verified: 2026-12-12

## Purpose and stack
- Shared repository of six on-demand agent skills for Codex and Antigravity.
- PowerShell scripts target Windows PowerShell 5.1+; there are no external runtime dependencies.

## Structure
- `skills/`: skill procedures and frontmatter.
- `core/`: shared agent rules, token policy, and work protocol.
- `scripts/`: global/project installers and validation scripts.
- `templates/`: project `AGENTS.md` and project-context template.
- `docs/`: Windows setup and token/quality guidance.
- `README.md`: user-facing installation and usage instructions.

## Entry points and checks
- `scripts/Install-Global.ps1`: install skills to Codex and Antigravity user directories.
- `scripts/Install-Project.ps1`: install into a project; `-WhatIf` previews without writing.
- `scripts/Test-Skills.ps1`: validate repository skill manifests.
- `scripts/Test-Install.ps1`: validate global installs, or use `-ProjectPath` for a project-local install.
- No separate build, lint, or unit-test framework is configured; the PowerShell validation scripts are the available checks.

## Constraints
- Preserve unrelated skill directories and existing project `AGENTS.md` / `.agent-context/PROJECT.md` files.
- Keep scripts compatible with Windows PowerShell 5.1 and avoid external dependencies.
