# ChatCut Homebrew tap

Vendor-maintained distribution of the stable [ChatCut Desktop](https://chatcut.io/)
application. This is not the official Homebrew Cask repository.

```sh
brew install --cask ChatCut-Inc/tap/chatcut
brew upgrade --cask ChatCut-Inc/tap/chatcut
brew uninstall --cask ChatCut-Inc/tap/chatcut
```

- Apple Silicon and Intel use their native, signed/notarized full offline DMGs.
- macOS Ventura (13) or newer is required. Gatekeeper/quarantine stay enabled.
- Downloads use immutable vendor HTTPS URLs and architecture-specific SHA-256.
- The app's own updater remains enabled. Updating Homebrew metadata does not
  disable or pin that updater.
- Uninstall, including the declared opt-in zap paths, preserves Application
  Support because it contains local projects and user data. Back up your projects
  before doing any manual cleanup.

## Release maintenance

The product's **Desktop Package Managers** workflow selects committed production
stable pointers, verifies exact artifact provenance, generates this cask, and
tests native installation/Gatekeeper/uninstall on Apple Silicon and Intel before
publication. It never rebuilds, promotes staged versions, uses online download
bootstrappers, or strips quarantine. It rejects downgrades and replacing the same
published version with different metadata. A failed package update is retried
independently of Desktop promotion.

The product workflow needs a dedicated cross-repository publication credential;
its ordinary `GITHUB_TOKEN` cannot write this tap. Cask CI in this repository is
read-only and receives no product signing or storage credentials.

This tap's CI runs cask style/audit/livecheck, install, signature and Gatekeeper
assessment, bundle/version checks and uninstall on both native architectures.
Those checks do not replace full application or previous-version upgrade QA.

For official `homebrew/cask` inclusion, follow the current
[acceptance policy](https://docs.brew.sh/Package-Acceptance-Policy),
[cask policy](https://docs.brew.sh/Acceptable-Casks) and
[submission guide](https://docs.brew.sh/Adding-Software-to-Homebrew).
Acceptance is a Homebrew maintainer decision; this vendor tap does not imply
Homebrew endorsement.
