# AI Work Log

## Prompts and results

- `/init`: orchestrated Git preparation, project scaffolding, build and tests, CI setup, and final validation in order.
- `/git-init`: inspected the Git repository and branches; added Rust, IDE, local-environment, and log exclusions to `.gitignore`.
- `/create-project`: initialized the `hello_rust` Cargo binary, added the project README and library source, and verified `cargo build`.
- `/create-build`: implemented `add(i32, i32)` and `BasicAddition`; formatting, tests, release build, and application output were verified.
- `/create-actions`: added equivalent Bash and Windows batch CI scripts, plus a GitHub Actions matrix for Ubuntu, Windows, and macOS. The workflow targets `develop` and `master`.
- `/check`: performed the final read-only structure, configuration, source, test, CI, documentation, formatting, build, and test validation.

## Issues and resolutions

- `cargo init` initially set Rust edition 2024, while the project specification requires edition 2021. Updated the generated `Cargo.toml` to edition 2021.
- `cargo init` appended a duplicate `/target` entry to the already-created `.gitignore`. Removed the generated duplicate and retained the existing ignore rules.
- A WSL Bash launcher could not start because no `/bin/bash` was available. `ci.sh` was successfully run using Git Bash at `C:\Program Files\Git\bin\bash.exe`.

## Verification

- `cargo build`: passed after scaffolding.
- `cargo fmt --check`, `cargo test`, `cargo test BasicAddition`, `cargo build --release`, and `cargo run`: passed after implementation. The application printed `Hello, world!`.
- `ci.bat` and `ci.sh` passed; `ci.sh` was invoked through `C:\Program Files\Git\bin\bash.exe`.
- The workflow was inspected, but YAML parsing was not performed because no YAML parser was available.
- Final `/check` result: see the validation output for this run.
