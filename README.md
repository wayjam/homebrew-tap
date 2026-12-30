# homebrew-tap

WayJam's personal Homebrew tap.

```sh
brew tap wayjam/tap
```

## Software

| Formula | Description | Install |
| --- | --- | --- |
| [rexipe](https://github.com/wayjam/rexipe) | Explicit plugin manager for Rex | `brew install wayjam/tap/rexipe` |

## rexipe

```sh
brew install wayjam/tap/rexipe
brew upgrade rexipe
brew uninstall rexipe
```

The formula installs the GitHub release binary for the current platform and depends on Git and curl.

| Platform | Asset |
| --- | --- |
| macOS Apple Silicon | `rexipe-aarch64-apple-darwin` |
| macOS Intel | `rexipe-x86_64-apple-darwin` |
| Linux ARM64 | `rexipe-aarch64-unknown-linux-musl` |
| Linux x86_64 | `rexipe-x86_64-unknown-linux-musl` |

## Maintaining this tap

Each formula lives in `Formula/`. After a rexipe release publishes `SHA256SUMS`:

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
