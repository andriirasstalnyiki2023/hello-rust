
---
name: project-scaffold
description: Creates a standard Rust Hello World project with Cargo, documentation, and Git configuration.
---

# Project Scaffold Skill

## Purpose

Create a clean, reproducible Rust Hello World project using Cargo.

## Project Requirements

- Project name: hello-rust
- Language: Rust
- Build system: Cargo
- Assignment variant: 4

## Required Structure

Create the following files:

- Cargo.toml
- src/main.rs
- src/lib.rs
- README.md
- .gitignore

Documentation directories will be created by the relevant skills.

## Implementation Instructions

### 1. Inspect

Before creating files:

- Inspect the current repository structure.
- Check whether Cargo.toml already exists.
- Inspect existing source files.
- Preserve existing user content.

### 2. Initialize Cargo

If Cargo.toml does not exist, initialize the project using:

`cargo init --name hello_rust`

Do not initialize a second Cargo project if one already exists.

### 3. Application

Implement a simple Hello World application.

The application must:

- Print `Hello, world!` to the console.
- Use a clear and readable Rust structure.
- Keep application logic in the library where appropriate.

### 4. Git Configuration

Create or update `.gitignore` with appropriate Rust exclusions:

- `/target/`
- Cargo temporary files
- IDE-specific files
- Local environment files
- Secrets and credentials

Never remove existing useful ignore rules.

### 5. README

Create README.md containing:

- Project title.
- Student: Расстальний Андрій.
- Group: 408.
- Laboratory work: 1.
- Variant: 4.
- Project description.
- Installation requirements.
- Build and test instructions.

### 6. Idempotency

The skill must be safe to run multiple times.

- Inspect files before modifying them.
- Do not duplicate existing configuration.
- Do not overwrite unrelated content.
- Report skipped files.
- Explain any conflicts before resolving them.

## Verification

After scaffolding:

1. Verify Cargo.toml exists.
2. Verify src/main.rs exists.
3. Verify src/lib.rs exists.
4. Verify README.md exists.
5. Verify .gitignore exists.
6. Run `cargo build`.

Report all created and modified files.

Do not commit or push changes automatically.
