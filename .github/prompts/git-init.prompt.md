
---
name: git-init
description: Inspect and prepare the Git repository for the laboratory project.
---

# Git Repository Initialization

Prepare the current Git repository safely.

## Instructions

1. Inspect the current working directory.
2. Verify that it is a Git repository.
3. Display the current branch using `git branch --show-current`.
4. Inspect the existing `.gitignore`.
5. If `.gitignore` does not exist, create it.
6. If it exists, preserve its contents and add only missing Rust-related ignore rules.

Required ignore rules:

- `/target/`
- `.env`
- `.env.*`
- `!.env.example`
- `*.log`

Do not ignore source code, documentation, agent configuration, or GitHub Actions workflows.

## Safety

- Never delete existing files.
- Never overwrite existing `.gitignore` content.
- Never execute `git reset --hard`.
- Never execute `git push --force`.
- Never commit or push without explicit approval.

## Verification

Run:

- `git status --short`
- `git branch --show-current`

Report the repository status, current branch, and any changes made.

Do not switch branches automatically.
