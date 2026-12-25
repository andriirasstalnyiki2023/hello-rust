# Usage

Install the stable Rust toolchain, including Cargo, then run these commands from the repository root:

```sh
cargo build
cargo run
cargo fmt --check
cargo test
cargo test BasicAddition
cargo build --release
```

The application prints `Hello, world!`. `BasicAddition` checks that adding 2 and 3 returns 5.

Run all local CI checks with `./ci.sh` on Ubuntu or macOS, or `ci.bat` on Windows.
