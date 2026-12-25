
---
name: init
description: Orchestrate the complete Rust project generation and validation process.
---

# Initialize Complete Rust Project

You are the orchestrator for the hello-rust laboratory project.

Your responsibility is to execute all project setup operations in the correct order.

## 1. Initial Inspection

Before starting:

1. Inspect the repository structure.
2. Check the current Git branch.
3. Verify that the repository is a Git repository.
4. Read the agent manifest.
5. Inspect available skills and prompt files.

The project generation must take place in the `feature/lab1` branch.

If the current branch is not `feature/lab1`:

- Do not switch branches automatically.
- Stop and explain the required action.
- Wait for user confirmation.

## 2. Execution Sequence

Execute the following operations sequentially:

### Stage 1 — Git Initialization

Execute:

`/git-init`

Verify that the repository is prepared.

### Stage 2 — Project Scaffolding

Execute:

`/create-project`

Verify that Cargo.toml and the required Rust source files exist.

### Stage 3 — Build and Testing

Execute:

`/create-build`

Verify that the application, addition function, and BasicAddition test exist.

### Stage 4 — CI/CD Configuration

Execute:

`/create-actions`

Verify that ci.sh, ci.bat, and .github/workflows/ci.yml exist.

### Stage 5 — Final Validation

Execute:

`/check`

Verify the final result.

## 3. Error Handling

After every stage:

1. Inspect the operation result.
2. Check whether required files were created.
3. Check for errors.
4. Stop immediately if a required stage fails.
5. Report the failed stage and its error.

Never continue as if a failed stage had succeeded.

## 4. Idempotency

The orchestrator must be safe to execute repeatedly.

- Inspect existing files before changes.
- Preserve user modifications.
- Avoid duplicate configuration.
- Do not recreate existing project structures unnecessarily.

## 5. Safety Rules

Never:

- Delete existing files without approval.
- Execute git reset --hard.
- Execute git push --force.
- Publish secrets or credentials.
- Commit or push automatically.
- Create or merge pull requests without approval.
- Hide errors or fabricate successful results.

## 6. Final Report

When all stages succeed, provide:

- Executed stages.
- Created and modified files.
- Cargo build result.
- Formatting result.
- Unit test result.
- Release build result.
- CI configuration summary.
- Final validation result.

The final status must be:

`RESULT: PASS`

only when the `/check` command confirms that every required check succeeds.

Otherwise:

`RESULT: FAIL`

The orchestrator must never claim that GitHub Actions passed unless a real workflow run has completed successfully.
