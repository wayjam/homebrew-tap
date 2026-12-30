class Rexipe < Formula
  desc "Explicit plugin manager for Rex"
  homepage "https://github.com/wayjam/rexipe"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "curl"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/wayjam/rexipe/releases/download/v0.1.0/rexipe-aarch64-apple-darwin"
      sha256 "0811663f8f980f71ea09eb466abddf53f1fec834c37d25651c91a169a4f678b2"
    end
    on_intel do
      url "https://github.com/wayjam/rexipe/releases/download/v0.1.0/rexipe-x86_64-apple-darwin"
      sha256 "a1d6837e5a7f7d615a521423d4bde920c014749c5096fe04caeb8b697237fbf9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wayjam/rexipe/releases/download/v0.1.0/rexipe-aarch64-unknown-linux-musl"
      sha256 "1f6803514b4c85385b8e0f6a9180e4ec11ce5a5d8b503335363f6e547ef53a1c"
    end
    on_intel do
      url "https://github.com/wayjam/rexipe/releases/download/v0.1.0/rexipe-x86_64-unknown-linux-musl"
      sha256 "0c985b652857bcf866f2c70a4d154faf7f97966d055bc799e5402fc2a78f8d7d"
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
