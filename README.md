# Klar Homebrew tap

```sh
brew install --cask klar-run/tap/plenty
brew install --cask klar-run/tap/ledge
```

| Cask | App |
|---|---|
| `plenty` | [Plenty](https://plenty.klar.run), an honest Mac cleaner ([source](https://github.com/klar-run/plenty)). Formerly `headroom-cleaner`. |
| `ledge` | [Ledge](https://ledge.klar.run), your Mac's notch as a panel for developers ([source](https://github.com/klar-run/ledge)). |

## Updating a cask after a release

Set `version` and `sha256` (printed by each app's `scripts/release.sh`) in `Casks/<app>.rb`, then
commit and push. `brew upgrade` picks it up.
