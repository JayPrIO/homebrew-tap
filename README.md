# Homebrew tap

Apps by [KaiHiwatari8](https://github.com/KaiHiwatari8), installable with [Homebrew](https://brew.sh).

## Siphon

A small macOS app that removes other apps along with the files they leave behind, and clears caches that can be safely made again. Needs macOS 15 or later, on Apple silicon or Intel.

```bash
brew install --cask kaihiwatari8/tap/siphon
```

This version is not notarised by Apple, so macOS blocks it the first time you open it. [How to allow it](https://siphon.docs.jaypr.io/install/#first-open).

| To | Run |
|---|---|
| Update | `brew upgrade --cask siphon` |
| Remove | `brew uninstall --cask siphon` |
| Remove with settings and history | `brew uninstall --cask --zap siphon` |

Read the [documentation](https://siphon.docs.jaypr.io) or [report a problem](https://github.com/KaiHiwatari8/homebrew-tap/issues).

## Publish a new version

1. Build `Siphon.dmg` and rename it to `Siphon-<version>.dmg`.
2. Create a release here with the tag `siphon-<version>` and attach the file.
3. Update `version` and `sha256` in `Casks/siphon.rb`, then push.
4. Check it with `brew audit --cask --online kaihiwatari8/tap/siphon`.
