#!/bin/sh
set -eu

version=${1:?usage: update-formula.sh VERSION SHA256SUMS}
sums=${2:?usage: update-formula.sh VERSION SHA256SUMS}
case $version in
  v*) version=${version#v} ;;
esac
case $version in
  *[!0-9A-Za-z.-]*|'')
    printf 'invalid version: %s\n' "$version" >&2
    exit 1
    ;;
esac
[ -f "$sums" ] || {
  printf 'missing checksum file: %s\n' "$sums" >&2
  exit 1
}

hash_for() {
  awk -v file="$1" '$2 == file { print $1; exit }' "$sums"
}

require_hash() {
  hash=$(hash_for "$1")
  case $hash in
    *[!0-9a-fA-F]*|'')
      printf 'missing or invalid SHA-256 for %s\n' "$1" >&2
      exit 1
      ;;
  esac
  [ ${#hash} -eq 64 ] || {
    printf 'missing or invalid SHA-256 for %s\n' "$1" >&2
    exit 1
  }
  printf '%s' "$hash"
}

macos_arm=$(require_hash rexipe-aarch64-apple-darwin)
macos_intel=$(require_hash rexipe-x86_64-apple-darwin)
linux_arm=$(require_hash rexipe-aarch64-unknown-linux-musl)
linux_intel=$(require_hash rexipe-x86_64-unknown-linux-musl)

root=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
formula=$root/Formula/rexipe.rb

cat > "$formula" <<EOF
class Rexipe < Formula
  desc "Explicit plugin manager for Rex"
  homepage "https://github.com/wayjam/rexipe"
  version "$version"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "curl"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/wayjam/rexipe/releases/download/v#{version}/rexipe-aarch64-apple-darwin"
      sha256 "$macos_arm"
    end
    on_intel do
      url "https://github.com/wayjam/rexipe/releases/download/v#{version}/rexipe-x86_64-apple-darwin"
      sha256 "$macos_intel"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wayjam/rexipe/releases/download/v#{version}/rexipe-aarch64-unknown-linux-musl"
      sha256 "$linux_arm"
    end
    on_intel do
      url "https://github.com/wayjam/rexipe/releases/download/v#{version}/rexipe-x86_64-unknown-linux-musl"
      sha256 "$linux_intel"
    end
  end

  def install
    asset = Dir["rexipe-*"].fetch(0)
    bin.install asset => "rexipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexipe --version")
  end
end
EOF

printf 'updated %s to %s\n' "$formula" "$version"
