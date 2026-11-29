# homebrew-mini-desktop

Homebrew tap for [mini-desktop](https://github.com/biks2013-tools/mini-desktop), a macOS menu-bar app that shows
live picture-in-picture miniatures of other Mission Control desktops.

```bash
brew install --cask biks2013-tools/mini-desktop/mini-desktop
```

The app is a universal build (Apple Silicon and Intel) for macOS 14 or later, signed with a Developer ID and
notarised by Apple. See the [mini-desktop README](https://github.com/biks2013-tools/mini-desktop#first-run) for the
first run.

| To | Run |
| --- | --- |
| Update | `brew upgrade --cask mini-desktop` |
| Uninstall | `brew uninstall --cask mini-desktop` |
| Uninstall and remove the configuration and saved state | `brew uninstall --zap --cask mini-desktop` |

## Releasing a new version

1. In the mini-desktop repository, set `VERSION` and `BUILD` in `build.sh`, then run `package.sh` from a fresh clone.
2. Create the GitHub release `v<version>` with `dist/mini-desktop-<version>.zip`.
3. Here, set `version` and `sha256` (from `dist/mini-desktop-<version>.zip.sha256`) in `Casks/mini-desktop.rb`.

Licence: MIT.
