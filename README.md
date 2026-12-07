# Homebrew Tap

This repository is a Homebrew tap for projects under `YunaBraska`.

## Install

```bash
brew tap yunabraska/tap
brew install --cask yunabraska/tap/podlord      # macOS
brew install --formula yunabraska/tap/podlord   # Linux
brew install --cask yunabraska/tap/squadspeak   # macOS
brew install --formula yunabraska/tap/squadspeak # Linux
brew install --cask yunabraska/tap/issuelight   # macOS
brew install --cask yunabraska/tap/pearchha     # macOS
brew install --cask yunabraska/tap/sentrio      # macOS
```

Casks and formulae are updated automatically from public upstream GitHub Releases.

Add one `# yuna-release: owner/repository` marker and one
`# yuna-release-asset: name-{version}.zip` marker for each platform asset. The
tap workflow downloads every declared asset from the latest stable release,
updates its version, URL, and SHA-256, then opens one `bot/maintenance-*` PR.
It dispatches formula CI for that exact branch commit; central weekly maintenance
merges it when green. When reusing that bot branch, the updater first merges
current `main`; a conflict leaves the remote branch untouched.

An architecture-specific cask keeps Homebrew's normal `arch` and dual
`sha256 arm:` / `intel:` stanza. Its markers name the ARM64 and x64 release
assets; the updater maps those names to the corresponding checksum.

The updater uses this repository's `GITHUB_TOKEN`; no maintenance token is needed.
See [automation ownership](https://github.com/YunaBraska/YunaBraska/blob/main/AUTOMATION.md).
