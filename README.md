# Homebrew tap for Glintshot

[Glintshot](https://glintshot.app/) is a small, fast screenshot tool for macOS, Windows and Linux: press a key, drag, annotate, paste.

## Install on macOS

```sh
brew install kubicl-tech/tap/glintshot
```

That adds this tap and installs the app in one step. Glintshot updates itself, so `brew upgrade` leaves it alone unless you run `brew upgrade --greedy`.

## Remove

```sh
brew uninstall glintshot
```

To also delete its settings and history, use `brew uninstall --zap glintshot`.

## About this tap

- The only file here is `Casks/glintshot.rb`. It points at the signed, notarized download on glintshot.app and is updated automatically with each release, so please don't edit it by hand.
- Glintshot's source code is private. This repository only holds the Homebrew recipe.
- Questions or problems: [glintshot.app](https://glintshot.app/).

## Other systems

Download Glintshot for Windows and Linux from [glintshot.app](https://glintshot.app/).
