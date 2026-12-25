@echo off
setlocal

where rustc >nul 2>nul
if errorlevel 1 (
    echo Rust compiler ^(rustc^) is not installed or not on PATH.
    exit /b 1
)

where cargo >nul 2>nul
if errorlevel 1 (
    echo Cargo is not installed or not on PATH.
    exit /b 1
)

echo Checking Rust formatting...
cargo fmt --check
if errorlevel 1 exit /b 1

echo Running tests...
cargo test
if errorlevel 1 exit /b 1

echo Building release artifacts...
cargo build --release
if errorlevel 1 exit /b 1

echo CI checks passed.
exit /b 0
