# Repository Instructions

## Project workflow

This repository currently defines the project through `.github/agents/build-engineer.agent.md`, three skills in `.github/skills/`, and six prompt commands in `.github/prompts/`. The prompts divide work into Git preparation, project scaffolding, build/tests, CI setup, validation, and `/init` orchestration. Follow the relevant skill when performing a stage; `/init` must stop when a required stage fails.

The intended deliverable is Laboratory Work 1, variant 4: a Rust Hello World application built with Cargo. The scaffold stage creates the project; the build-and-test stage adds application functionality and its unit test; the GitHub Actions stage adds local CI scripts and a matrix workflow; `/check` validates the result.

## Build and test

The project configuration requires these commands after the Cargo project has been scaffolded:

```sh
cargo fmt --check
cargo test
cargo test BasicAddition
cargo build --release
```

`cargo test BasicAddition` runs the named addition test by Cargo's test-name filter. The project configuration does not specify a separate linter. The local CI scripts, when added, must run formatting, tests, and a release build; GitHub Actions should invoke those scripts.

## Rust conventions and requirements

- Cargo package metadata: package name `hello_rust`, version `0.1.0`, edition `2021`.
- The application prints exactly `Hello, world!`; keep reusable application logic in the library where appropriate.
- Implement `pub fn add(a: i32, b: i32) -> i32` in `src/lib.rs`.
- Preserve the required unit test name `BasicAddition`; it verifies `add(2, 3) == 5`. The project skill explicitly allows this non-snake-case test name.
- The expected documentation includes `README.md` and `docs/architecture.md`, `docs/usage.md`, and `docs/ai-log.md`. The README requirements specify student Расстальний Андрій, group 408, lab 1, variant 4.

## Branches, CI, and safety

- The agent manifest assigns `main` as stable, `develop` for agent configuration, and `feature/lab1` for the project implementation. Project-generation prompts require `feature/lab1`; check the current branch and do not switch branches automatically.
- There is a branch-name inconsistency to resolve before changing CI: `.github/skills/github-actions/SKILL.md` targets `develop` and `master`, while the agent manifest identifies `main` and `develop` as the stable/configuration branches. Do not silently choose one convention.
- The CI workflow is intended to test Ubuntu, Windows, and macOS, using `ci.sh` on Unix runners and `ci.bat` on Windows. Both scripts should fail when formatting, tests, or release build fail.
- Preserve existing user content. Do not delete files, force-push, publish credentials, or commit, push, or create/merge pull requests without explicit user approval.
- Communicate with the user in Ukrainian; keep code, commands, and technical identifiers in English.
