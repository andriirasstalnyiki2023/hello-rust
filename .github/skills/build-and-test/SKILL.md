
---
name: build-and-test
description: Configures Rust Cargo builds, implements application functionality, and creates automated unit tests.
---

# Build and Test Skill

## Purpose

Configure the Rust build system and implement automated testing for the hello-rust project.

## Requirements

- Programming language: Rust
- Build system: Cargo
- Test framework: Rust built-in testing framework
- Main test command: `cargo test`

## 1. Inspect Project

Before making changes:

- Read Cargo.toml.
- Inspect src/main.rs and src/lib.rs.
- Inspect existing tests.
- Preserve existing functionality.
- Avoid duplicating existing implementations.

## 2. Cargo Configuration

Ensure that Cargo.toml contains valid package metadata:

- Package name: hello_rust
- Version: 0.1.0
- Edition: 2021

Do not overwrite existing dependencies or configuration unnecessarily.

## 3. Application Implementation

Implement a public function in src/lib.rs:

`pub fn add(a: i32, b: i32) -> i32`

The function must return the sum of its two arguments.

Keep the implementation simple and readable.

The application must continue to display:

`Hello, world!`

## 4. Unit Testing

Create a unit test named `BasicAddition`.

The test must verify that:

`add(2, 3) == 5`

Example:

```rust
#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    #[allow(non_snake_case)]
    fn BasicAddition() {
        assert_eq!(add(2, 3), 5);
    }
}
```

Do not remove existing tests.

## 5. Build and Formatting

Run the following commands:

1. `cargo fmt --check`
2. `cargo test`
3. `cargo build --release`

Report the actual result of each command.

If a command fails:

- Inspect the error.
- Identify the cause.
- Apply a minimal correction.
- Run the failed command again.

Never report success without executing the command.

## 6. Idempotency

- Inspect files before modifying them.
- Do not duplicate functions or tests.
- Preserve unrelated code.
- Make repeated execution safe.

## 7. Completion Criteria

The skill is complete when:

- Cargo configuration is valid.
- The addition function is implemented.
- BasicAddition unit test exists.
- Formatting check passes.
- All tests pass.
- Release build succeeds.

Do not commit or push changes automatically.
