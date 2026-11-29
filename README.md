# VIctory NVIDIA 1080p Frame-Time build

This package contains the experimental 1080p Frame-Time build, its standalone Windows launcher, and a snapshot of the modified VIctory-NVIDIA source based on revision 0915e8d7f6471173cd368b604646250191633393.

The changes include GPU wait handling for dynamic descriptors and texture bakes, buffer refresh filtering, upload packing, and diagnostics for stalls and sampled GPU pass timings. In the gameplay test, the build still had frame pacing problems. Treat it as a test build.

## Run on Windows

1. Keep the launcher and `victory-1080p-frame-time.exe` in the same folder.
2. Put your existing game installation in a `Game` folder beside the launcher, or edit `game_folder` in the launcher to point to the directory containing `game_scarlett_master.exe`.
3. Put your compatible NVIDIA Streamline runtime under `%LOCALAPPDATA%\VIctory\nvidia-sdk\Streamline\bin\x64`, or edit `dlss_folder` in the launcher. Keep `sl.interposer.dll` with its companion DLLs.
4. Run `Play-SeriesX-1080p-Frame-Time.cmd`. From Command Prompt, use `--check` to validate the setup without starting the game or `--timings` to collect additional GPU timing samples in gameplay.

Game files, NVIDIA DLLs, personal settings, saves, caches, and logs are supplied separately.

## Build from source

With the Windows Rust toolchain listed in `source/rust-toolchain.toml` and the MSVC C++ build tools and Windows SDK installed, run `cargo build --release --locked -p victory` from the `source` directory. The output is `source/target/release/victory.exe`. To use it with the launcher, copy it next to the script and name it `victory-1080p-frame-time.exe`, or set `candidate` to its full path.

Packaged executable SHA-256: c8096062c9a60362fc3c0dc89c837d7ac0f049376b9f9dea663bb68ffd34ef50

Upstream: [VIctory-NVIDIA](https://github.com/trustno1-coder/VIctory-NVIDIA). The upstream credits and license notices are retained in [the source tree](source/README.md). See [LICENSE](LICENSE).
