# Klar Homebrew tap

```sh
brew install --cask klar-run/tap/plenty
```

| Cask | App |
|---|---|
| `plenty` | [Plenty](https://plenty.klar.run), an honest Mac cleaner ([source](https://github.com/klar-run/plenty)). Formerly `headroom-cleaner`. |

## Updating a cask after a release

Set `version` and `sha256` (printed by Plenty's `scripts/release.sh`) in `Casks/plenty.rb`, then
commit and push. `brew upgrade` picks it up.
