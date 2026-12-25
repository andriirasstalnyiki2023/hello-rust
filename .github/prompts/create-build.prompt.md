
---
name: create-build
description: Implement Rust functionality, configure Cargo, and run automated tests.
---

# Create Build Configuration

Execute the `build-and-test` skill.

## Instructions

1. Read `.github/skills/build-and-test/SKILL.md`.
2. Verify that the current Git branch is `feature/lab1`.
3. Inspect Cargo.toml and existing Rust source files.
4. Configure Cargo package metadata:
   - Name: hello_rust
   - Version: 0.1.0
   - Edition: 2021
5. Implement the public addition function:

`pub fn add(a: i32, b: i32) -> i32`

6. Ensure the application prints `Hello, world!`.
7. Implement the unit test `BasicAddition`.
8. Verify that the test checks `add(2, 3) == 5`.

## Verification

Run the following commands:

- `cargo fmt --check`
- `cargo test`
- `cargo build --release`

If a command fails:

1. Inspect the error.
2. Identify the cause.
3. Apply a minimal correction.
4. Run the failed command again.

## Safety

- Preserve existing source code where possible.
- Do not duplicate functions or tests.
- Do not delete unrelated files.
- Do not commit or push automatically.

## Final Report

Report:

- Files created or modified.
- Cargo configuration.
- Test results.
- Formatting result.
- Release build result.

Never report PASS unless all required checks actually succeed.
