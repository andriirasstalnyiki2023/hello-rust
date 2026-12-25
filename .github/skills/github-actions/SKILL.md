
---
name: github-actions
description: Creates cross-platform CI scripts and GitHub Actions workflows for Rust projects.
---

# GitHub Actions Skill

## Purpose

Configure automated build and test operations for the hello-rust project using GitHub Actions.

## Requirements

- Language: Rust
- Build system: Cargo
- CI platform: GitHub Actions
- Operating systems:
  - Ubuntu
  - Windows
  - macOS

## 1. Inspect Existing Configuration

Before making changes:

- Inspect the repository structure.
- Check for existing CI scripts.
- Check for existing GitHub Actions workflows.
- Preserve unrelated configuration.
- Avoid duplicate workflows.

## 2. Local CI Scripts

Create two scripts in the repository root:

### ci.sh

The Bash script must:

1. Stop execution if any command fails.
2. Check Rust and Cargo availability.
3. Run `cargo fmt --check`.
4. Run `cargo test`.
5. Run `cargo build --release`.

Use clear output messages for each stage.

### ci.bat

The Windows batch script must:

1. Stop execution if any command fails.
2. Check Rust and Cargo availability.
3. Run `cargo fmt --check`.
4. Run `cargo test`.
5. Run `cargo build --release`.

Return a non-zero exit code when any operation fails.

Both scripts must perform equivalent validation.

## 3. GitHub Actions Workflow

Create:

`.github/workflows/ci.yml`

The workflow must:

- Run on push and pull_request.
- Monitor the `develop` and `master` branches.
- Use a single job with a matrix strategy.
- Run on:
  - ubuntu-latest
  - windows-latest
  - macos-latest
- Check out the repository.
- Install or configure the stable Rust toolchain.
- Run the appropriate local CI script:
  - `./ci.sh` on Ubuntu and macOS.
  - `./ci.bat` on Windows.

The workflow must fail if a build or test operation fails.

## 4. Workflow Example

Use this general structure:

```yaml
name: Rust CI

on:
  push:
    branches: [develop, master]
  pull_request:
    branches: [develop, master]

jobs:
  build-and-test:
    name: Build and Test (${{ matrix.os }})
    runs-on: ${{ matrix.os }}

    strategy:
      fail-fast: false
      matrix:
        os: [ubuntu-latest, windows-latest, macos-latest]

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Install stable Rust
        uses: dtolnay/rust-toolchain@stable

      - name: Run CI scripts
        shell: bash
        run: |
          if [[ "$RUNNER_OS" == "Windows" ]]; then
            ./ci.bat
          else
            chmod +x ./ci.sh
            ./ci.sh
          fi
```

Adapt the workflow if needed to ensure correct execution on all three platforms.

## 5. Safety and Idempotency

- Inspect existing files before editing.
- Do not overwrite unrelated workflow files.
- Do not add secrets or credentials.
- Do not execute git push automatically.
- Do not create pull requests automatically.
- Make repeated execution safe.

## 6. Verification

Verify that:

- ci.sh exists.
- ci.bat exists.
- .github/workflows/ci.yml exists.
- All three operating systems are included in the matrix.
- Workflow triggers include push and pull_request.
- The workflow invokes the local CI scripts.
- CI scripts execute formatting, tests, and release build.

Report all created and modified files.

Do not commit or push changes automatically.
