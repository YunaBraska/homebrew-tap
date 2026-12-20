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
tap reads the latest stable releases, verifies changed downloads against GitHub's
SHA-256 digests and updates versions and checksums. URLs use `#{version}`.
The weekly dispatcher requests a sync when a release appears. Daily reconciliation
also catches releases outside that batch. Manual runs preview changes by default.

The tap runs the same formula checks on the exact generated commit in a read-only
job. It merges only its own update PR after verification, provided both the head
and base are unchanged. An unchanged version with different checksums needs review.

An architecture-specific cask keeps Homebrew's normal `arch` and dual
`sha256 arm:` / `intel:` stanza. Its markers name the ARM64 and x64 release
assets; the updater maps those names to the corresponding checksum.

The updater uses this repository's `GITHUB_TOKEN`; no maintenance token is needed.
See [automation ownership](https://github.com/YunaBraska/YunaBraska/blob/main/AUTOMATION.md).
