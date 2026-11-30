# 23step Homebrew Tap

Official Homebrew tap for [23step](https://23step.com). Source code for the CLI, Desktop Overlay, and coding-agent hooks is published in [23Step/23step-client](https://github.com/23Step/23step-client) under Apache-2.0.

## Install 23step CLI (macOS & Linux)

The `23step` CLI is **Apple Developer ID signed & notarized** on macOS and supports Apple Silicon (`arm64`), Intel (`amd64`), and Linux (`arm64`/`amd64`):

```bash
brew install 23step/tap/23step
```

After installing, configure coding-agent hooks directly from the signed binary (no `curl | sh` needed):

```bash
23step hooks install --global claude codex cursor gemini
23step doctor
```

## Install 23step Overlay (macOS)

`23step Overlay` is **Apple Developer ID signed & notarized** and supports both Apple Silicon (`arm64`) and Intel (`amd64`) Macs:

```bash
brew install --cask 23step/tap/23step-overlay
open -a "23step Overlay"
```

Once installed, **23step Overlay** verifies SHA-256 digests, Ed25519 manifest signatures, and Apple Developer ID signatures before applying updates.

## Upgrading

```bash
brew update
brew upgrade 23step/tap/23step
brew upgrade --cask 23step/tap/23step-overlay
```

See [23step.com/getting-started](https://23step.com/getting-started) for setup guides and [23step.com/security#client-security](https://23step.com/security#client-security) for signing key fingerprints and provenance verification.
