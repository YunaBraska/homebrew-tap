# Homebrew Tap

This repository is a Homebrew tap for projects under `YunaBraska`.

## Install

Run the command for your app and operating system. Homebrew adds the tap
automatically if you do not have it yet.

| App | macOS | Linux |
| --- | --- | --- |
| IssueLight | `brew install --cask yunabraska/tap/issuelight` | |
| PearchHA | `brew install --cask yunabraska/tap/pearchha` | |
| PodLord | `brew install --cask yunabraska/tap/podlord` | `brew install --formula yunabraska/tap/podlord` |
| Sentrio | `brew install --cask yunabraska/tap/sentrio` | |
| SquadSpeak | `brew install --cask yunabraska/tap/squadspeak` | `brew install --formula yunabraska/tap/squadspeak` |

## Homebrew cannot find the app

If Homebrew reports that a cask is unavailable or a file does not exist,
check the app name above and run `brew tap-info yunabraska/tap`.

- If **From** points to this GitHub repository, run `brew update` and retry the install command.
- If **From** points to a local folder, `brew update` only checks that folder.
  To switch from an old local copy to the public repository, run the two commands
  below. Skip this step if you need to keep a custom mirror.

```sh
brew tap --custom-remote yunabraska/tap https://github.com/YunaBraska/homebrew-tap.git
brew update
```

Run `brew tap-info yunabraska/tap` again. Check that the app is listed under
**Casks** on macOS or **Formulae** on Linux, then retry the install command.

## Release automation

Casks and formulae are updated automatically from public upstream GitHub Releases.

Add one `# yuna-release: owner/repository` marker and one
`# yuna-release-asset: name-{version}.zip` marker for each platform asset. The
tap reads the latest stable releases, verifies changed downloads against GitHub's
SHA-256 digests and updates versions and checksums. URLs use `#{version}`.
The tap checks at 11:47, 14:47 and 17:47 UTC on Mondays and at 20:37 UTC
every day. Manual runs preview changes by default.
Each product gets its own checks and pull request. Its cask and formula stay
together. A failure leaves that product unchanged and the next one still runs.

The tap installs changed casks in isolated folders, checks their signatures
and matches each installed version and macOS requirement to the cask. Linux
formulae are installed and tested on both architectures. The tap merges only
its own update PR after verification, provided both the head
and base are unchanged. An unchanged version with different checksums needs review.

An architecture-specific cask keeps Homebrew's normal `arch` and dual
`sha256 arm:` / `intel:` stanza. Its markers name the ARM64 and x64 release
assets; the updater maps those names to the corresponding checksum.

The updater uses this repository's `GITHUB_TOKEN`; no maintenance token is needed.
See [automation ownership](https://github.com/YunaBraska/YunaBraska/blob/main/AUTOMATION.md).
