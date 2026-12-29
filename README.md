# homebrew-tap

Homebrew tap for [rexipe](https://github.com/wayjam/rexipe).

```sh
brew install wayjam/tap/rexipe
```

`wayjam/rexipe` has no GitHub release yet. The formula URLs point at `v0.1.0`, and the current checksums are placeholders until the first release writes `SHA256SUMS`. After that release, `brew install wayjam/tap/rexipe` installs the published binary.

The formula installs the GitHub release binary for the current platform:

| Platform | Asset |
| --- | --- |
| macOS Apple Silicon | `rexipe-aarch64-apple-darwin` |
| macOS Intel | `rexipe-x86_64-apple-darwin` |
| Linux ARM64 | `rexipe-aarch64-unknown-linux-musl` |
| Linux x86_64 | `rexipe-x86_64-unknown-linux-musl` |

Upgrade and remove with Homebrew:

```sh
brew upgrade rexipe
brew uninstall rexipe
```

## Updating the formula

After a rexipe release publishes `SHA256SUMS`:

```sh
sh scripts/update-formula.sh 0.1.0 SHA256SUMS
```

The rexipe release workflow runs the same script and pushes the result when `HOMEBREW_TAP_TOKEN` can write to this repository.

## Local check

```sh
brew tap wayjam/tap "$PWD"
brew style Formula/rexipe.rb
brew audit --formula wayjam/tap/rexipe
brew install --formula wayjam/tap/rexipe
brew test wayjam/tap/rexipe
```
