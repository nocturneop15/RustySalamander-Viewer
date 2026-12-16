# RustySalamander-Viewer

Viewer: a plugin for [RustySalamander](https://github.com/nocturneop15/RustySalamander). Shows files as text, in the encoding it detects or one you choose, or as hex (F3).

## Install

In RustySalamander 0.9.23-beta or later: Settings → Plugins, select **Viewer**, **Install**. The program's update check offers newer releases.

By hand: close RustySalamander and unzip `viewer-<version>-api<interface>.zip` from a release into the `plugins` folder next to `rustysalamander.exe` (it holds the folder `viewer`).

## Build

Builds run on Windows 10/11, 64-bit. You need:

1. **Rust** through [rustup](https://rustup.rs), with the **GNU host**: install rustup with `rustup-init.exe --default-host x86_64-pc-windows-gnu`, or after installing run `rustup set default-host x86_64-pc-windows-gnu`. `rust-toolchain.toml` then picks the stable toolchain and the `x86_64-pc-windows-gnu` target on its own.
2. **MinGW-w64** (the GNU target's linker and C compiler): [WinLibs](https://winlibs.com), `winget install BrechtSanders.WinLibs.POSIX.UCRT`. `env.ps1` puts the WinLibs that winget installed on PATH; any other MinGW-w64 gcc already on PATH works too (the automatic build uses MSYS2's UCRT64 one).
3. **An internet connection** for the first build: Cargo fetches the dependencies, including RustySalamander's shared crates from [its repository](https://github.com/nocturneop15/RustySalamander) at the tag `v0.9.23-beta`. No copy of RustySalamander is needed next to this folder.

```powershell
git clone https://github.com/nocturneop15/RustySalamander-Viewer
cd RustySalamander-Viewer
. .\env.ps1          # MinGW on PATH; temporary files into target\tmp
cargo test          # build and run the tests
.\package.ps1        # release build → target\release\dist: the plugin folder and its release zip
```

**Automatic build:** GitHub Actions (`.github/workflows/build.yml`) builds, tests and packages every push and pull request the same way; the release zip is kept with each run under **Artifacts**.

**A newer RustySalamander:** to build against a later release of the program's crates, change the tag `v0.9.23-beta` everywhere in `Cargo.toml` (also in the `epaint` patch, where there is one) and run `cargo update`.

Releases are tagged `viewer-v<version>`, with the zip `viewer-<version>-api<interface>.zip` attached; the changes are in [CHANGELOG.md](CHANGELOG.md).

## License

GNU General Public License, version 2 or (at your option) any later version. See [LICENSE](LICENSE).
