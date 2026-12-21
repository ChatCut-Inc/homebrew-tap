# ChatCut Homebrew Tap (Superseded by Official Homebrew Cask)

> **Use the official Homebrew Cask instead.** ChatCut Desktop is published in the official [Homebrew Cask](https://formulae.brew.sh/cask/chatcut) repository (merged December 19, 2026 via [Homebrew/homebrew-cask#312425](https://github.com/Homebrew/homebrew-cask/pull/312425)).

## Install ChatCut Desktop (macOS)

```sh
brew install --cask chatcut
brew upgrade --cask chatcut
brew uninstall --cask chatcut
```

For macOS, Windows (x64), and Linux (x64 glibc AppImage) installers and agent setup guides, see [chatcut.io/desktop](https://chatcut.io/desktop) and [ChatCut Product Facts](https://chatcut.io/docs/product-facts).

## Migrating from this legacy tap

`Casks/chatcut.rb` in this repository is a legacy vendor tap frozen at `0.9.1` (November 2026). If you previously installed ChatCut from `ChatCut-Inc/tap/chatcut`, switch to the official cask:

```sh
brew uninstall --cask ChatCut-Inc/tap/chatcut
brew untap ChatCut-Inc/tap
brew install --cask chatcut
```

*(Existing local projects and user data in `~/Library/Application Support/ChatCut` are preserved during cask removal.)*
