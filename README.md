# 23step Homebrew Tap

Official Homebrew tap for [23step](https://23step.com).

## Install 23step Overlay (macOS)

`23step Overlay` is **Apple Developer ID signed & notarized** and supports both Apple Silicon (`arm64`) and Intel (`amd64`) Macs:

```bash
brew install --cask 23step/tap/23step-overlay
```

Once installed, **23step Overlay** updates itself automatically in the background (verifying SHA-256 digests and Developer ID signatures before applying updates).

## Install CLI + MCP + Overlay together

If you also want the `23step` and `23step-mcp` CLI binaries in `~/.local/bin`:

```bash
curl -fsSL https://api.23step.com/install.sh | sh -s -- --overlay
```

See [23step.com/getting-started/desktop-overlay](https://23step.com/getting-started/desktop-overlay) for API key setup and usage.
