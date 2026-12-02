# 23step Homebrew Tap

Official Homebrew tap for [23step](https://23step.com) and [23step Open](https://open.23step.com). Source code for the CLI, Desktop Overlay, and coding-agent hooks is published in [23Step/23step](https://github.com/23Step/23step) under Apache-2.0.

> **How releases reach this tap:** This repository holds only Homebrew recipes (`Formula/step23.rb` + `Aliases/23step`, and `Casks/23step-overlay.rb`) with pinned SHA-256 digests and CI audit checks. Prebuilt release archives are built and published upstream:
> - **`23step` CLI (`Formula/step23.rb`):** built and published on tagged releases of [`23Step/23step`](https://github.com/23Step/23step/releases) with pinned `SHA256SUMS` and GitHub Build Provenance Attestations.
> - **`23step-overlay` (`Casks/23step-overlay.rb`):** Apple Developer ID signed & notarized macOS bundles published to immutable versioned archives under `https://api.23step.com/dist/releases/<version>/`.

## Install 23step CLI (macOS & Linux)

Supports Apple Silicon (`arm64`), Intel (`amd64`), and Linux (`arm64`/`amd64`):

```bash
brew install 23step/tap/23step
```

After installing, configure coding-agent hooks directly from the binary (no `curl | sh` needed):

```bash
23step hooks install --global claude codex cursor gemini
23step doctor
```

## Install 23step Overlay (macOS 13 Ventura or later)

`23step Overlay` is **Apple Developer ID signed & notarized** and supports both Apple Silicon (`arm64`) and Intel (`amd64`) Macs:

```bash
brew install --cask 23step/tap/23step-overlay
open -a "23step Overlay"
```

## Upgrading

Both Homebrew-managed packages detect Homebrew ownership and direct upgrades through `brew`:

```bash
brew update
brew upgrade 23step/tap/23step
brew upgrade --cask 23step/tap/23step-overlay
```

See [23step.com/getting-started](https://23step.com/getting-started) for setup guides and [23step.com/security#client-security](https://23step.com/security#client-security) for signing key fingerprints and provenance verification.
