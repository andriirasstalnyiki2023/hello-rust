
---
name: create-actions
description: Create cross-platform CI scripts and GitHub Actions workflow.
---

# Create GitHub Actions CI/CD

Execute the `github-actions` skill.

## Instructions

1. Read `.github/skills/github-actions/SKILL.md`.
2. Verify that the current Git branch is `feature/lab1`.
3. Inspect existing CI scripts and workflows.
4. Preserve existing configuration where possible.

## Required Files

Create or update:

- `ci.sh`
- `ci.bat`
- `.github/workflows/ci.yml`

## CI Script Requirements

Both scripts must execute:

1. `cargo fmt --check`
2. `cargo test`
3. `cargo build --release`

Stop execution when any command fails.

Use appropriate shell syntax for each operating system.

## GitHub Actions Requirements

Configure:

- Workflow name: Rust CI.
- Triggers: push and pull_request.
- Target branches: develop and master.
- One job with a matrix strategy.
- Ubuntu, Windows, and macOS runners.
- Stable Rust toolchain.
- Checkout action.
- Local CI scripts for build and test execution.

Use:

- `./ci.sh` on Ubuntu and macOS.
- `./ci.bat` on Windows.

Ensure Windows executes the batch file using an appropriate shell.

## Verification

Inspect the generated YAML and verify:

- Both workflow triggers exist.
- Both target branches are configured.
- All three operating systems are present.
- The workflow invokes the appropriate local scripts.
- Failures propagate correctly.

Do not claim that remote CI passed unless an actual GitHub Actions run confirms it.

## Safety

- Do not overwrite unrelated workflows.
- Do not introduce secrets or credentials.
- Do not delete existing files.
- Do not commit or push automatically.

## Final Report

List all generated files and summarize the workflow configuration and verification results.
