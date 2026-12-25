
---
name: create-project
description: Create the Rust Hello World project using the project-scaffold skill.
---

# Create Rust Project

Execute the `project-scaffold` skill.

## Instructions

1. Read `.github/skills/project-scaffold/SKILL.md`.
2. Inspect the current repository and Git branch.
3. Verify that the current branch is `feature/lab1`.
   - If it is not, stop and inform the user.
4. Inspect existing project files.
5. Create the Rust Cargo project according to the skill.
6. Implement the Hello World application.
7. Create or update README.md.
8. Create or update .gitignore without removing existing useful rules.

## Required Files

- Cargo.toml
- src/main.rs
- src/lib.rs
- README.md
- .gitignore

## Safety

- Preserve existing user content.
- Do not overwrite unrelated files.
- Do not delete files.
- Do not commit or push automatically.

## Verification

Verify that all required files exist.

Run:

`cargo build`

Report created, modified, and skipped files, together with the actual build result.
