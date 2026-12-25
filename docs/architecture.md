# Architecture

The Cargo package is named `hello_rust`. The `src/main.rs` binary is the application entry point and prints `Hello, world!`. Reusable functionality belongs in the library crate at `src/lib.rs`, which exposes `add(a, b)` and contains the `BasicAddition` unit test.

The local CI scripts run the same formatting, test, and release-build checks. GitHub Actions runs the appropriate script in a matrix across Ubuntu, Windows, and macOS. The workflow watches the `develop` and `master` branches.
