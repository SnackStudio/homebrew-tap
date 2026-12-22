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
| `bento` | cask | [Bento](https://bento.snackstud.io): one library of skills, rules and tools for Claude Code, Codex and Antigravity, with the `bento` command. Requires macOS 15 or later. Pre-1.0 (0.2.0). |
| `peel` | cask | [Peel](https://filesunwrapped.com): a free Mac unarchiver that opens ZIP, RAR, 7z and TAR archives like folders in Finder. Release 1.5.2, downloaded from [peel-releases](https://github.com/SnackStudio/peel-releases). |
| `pistachio` | cask | [Pistachio](https://secretsinashell.com): secrets for your Mac and your coding agents, kept in iCloud Keychain. Requires macOS 15 or later. Pre-1.0 (0.8.0). |
| `pistachio-cli` | formula | Pistachio's command-line tool alone, for a Mac that has the app from the Mac App Store. |
| `rind` | formula | Peel's archive engine: the `peel` command-line tool, `libpeel` and `peel.h`, for macOS (universal) and Linux (x86_64, aarch64). See [filesunwrapped.com/developers](https://filesunwrapped.com/developers). |

`rind` and the `peel` cask both provide a `peel` command; install the one you need. Install Bento by its full name, `snackstudio/tap/bento`: Homebrew's own `bento` is a different program with a command of the same name.

The cask installs `Pistachio.app` from the [SnackStudio/pistachio](https://github.com/SnackStudio/pistachio/releases) releases and links its command-line tool as `pistachio` and `pst`, plus `pist`, `lk` and `latchkey` as older names. `brew upgrade` from 0.5.0 replaces `Latchkey.app` with `Pistachio.app`.

## Updating

```bash
brew update && brew upgrade
```

## License

MIT for the files in this tap. See [LICENSE](LICENSE). The software the tap installs has its own license: Bento and Peel are proprietary, Pistachio is under the [FSL-1.1-ALv2](https://github.com/SnackStudio/pistachio/blob/main/LICENSE.md). Report security issues as described in [SECURITY.md](SECURITY.md).
