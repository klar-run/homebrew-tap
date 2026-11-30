# Klar Homebrew tap

```sh
brew install --cask klar-run/tap/headroom-cleaner
```

| Cask | App |
|---|---|
| `headroom-cleaner` | [Headroom](https://headroom.klar.run), an honest Mac cleaner ([source](https://github.com/klar-run/headroom)) |

## Updating a cask after a release

Set `version` and `sha256` (printed by Headroom's `scripts/release.sh`) in
`Casks/headroom-cleaner.rb`, then commit and push. `brew upgrade` picks it up.
