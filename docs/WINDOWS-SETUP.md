# Windows Setup

## PowerShell execution policy
The installer can be run for the current process only:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

This does not change the machine-wide policy. If your organization manages execution policy, follow its policy rather than bypassing it.

## Git workflow
Keep this repository as the single source of truth. Make edits here, commit and push, then run the installer on each machine. Never commit secrets.

## Install locations
- Codex user skills: `$HOME\.agents\skills`
- Antigravity user skills: `$HOME\.gemini\config\skills`
- Project skills: `<project>\.agents\skills`

## Refresh
After syncing global skills, restart the relevant agent session if skills do not appear. In Antigravity CLI, `/skills reload` is documented for reloading newly added skills. Codex detects changes; restarting is a safe fallback if discovery is stale.

## Troubleshooting
- Run `Test-Skills.ps1` from the repository.
- Run `Test-Install.ps1` to check target copies.
- Confirm every skill folder contains `SKILL.md`.
- Confirm YAML frontmatter has `name` and `description`.
- Open a new agent session in the intended project.
- Confirm the project root is the folder containing `.agents` / `AGENTS.md`.
