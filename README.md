# Snack Studio Homebrew tap

Homebrew casks and a formula for Snack Studio software on macOS.

```bash
brew tap snackstudio/tap
brew install --cask snackstudio/tap/bento
brew install --cask snackstudio/tap/peel
brew install --cask snackstudio/tap/pistachio
brew install snackstudio/tap/rind
```

| Package | Kind | What it installs |
| --- | --- | --- |
| `bento` | cask | [Bento](https://bento.snackstud.io): one library of skills, rules and tools for Claude Code, Codex and Antigravity, with the `bento` command. Requires macOS 15 or later. Pre-1.0 (0.1.0). |
| `peel` | cask | [Peel](https://filesunwrapped.com): a free Mac unarchiver that opens ZIP, RAR, 7z and TAR archives like folders in Finder. Release 1.5.1, downloaded from [peel-releases](https://github.com/SnackStudio/peel-releases). |
| `pistachio` | cask | [Pistachio](https://secretsinashell.com): development credentials in your Mac's iCloud Keychain, filled in when a command starts. Requires macOS 15 or later. Pre-1.0 (0.5.0). |
| `rind` | formula | Peel's archive engine: the `peel` command-line tool, `libpeel` and `peel.h`, for macOS (universal) and Linux (x86_64, aarch64). See [filesunwrapped.com/developers](https://filesunwrapped.com/developers). |

`rind` and the `peel` cask both provide a `peel` command; install the one you need. Install Bento by its full name, `snackstudio/tap/bento`: Homebrew's own `bento` is a different program with a command of the same name.

The Pistachio release assets and app bundle are still named Latchkey, so the cask downloads `Latchkey-<version>.dmg` from [SnackStudio/pistachio](https://github.com/SnackStudio/pistachio/releases). The cask also links its command-line tool as `pistachio`, `lk` and `latchkey`.

## Updating

```bash
brew update && brew upgrade
```

## License

MIT for the files in this tap. See [LICENSE](LICENSE). The software the tap installs has its own license: Bento and Peel are proprietary, Pistachio is under the [FSL-1.1-ALv2](https://github.com/SnackStudio/pistachio/blob/main/LICENSE.md). Report security issues as described in [SECURITY.md](SECURITY.md).
