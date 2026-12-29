class Rexipe < Formula
  desc "Explicit plugin manager for Rex"
  homepage "https://github.com/wayjam/rexipe"
  version "0.1.0"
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
      sha256 "230d27760842c1f457fa6b57c6cd7431e932657e6041645b2587589450ee60f2"
    end
    on_intel do
      url "https://github.com/wayjam/rexipe/releases/download/v#{version}/rexipe-x86_64-apple-darwin"
      sha256 "230d27760842c1f457fa6b57c6cd7431e932657e6041645b2587589450ee60f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wayjam/rexipe/releases/download/v#{version}/rexipe-aarch64-unknown-linux-musl"
      sha256 "230d27760842c1f457fa6b57c6cd7431e932657e6041645b2587589450ee60f2"
    end
    on_intel do
      url "https://github.com/wayjam/rexipe/releases/download/v#{version}/rexipe-x86_64-unknown-linux-musl"
      sha256 "230d27760842c1f457fa6b57c6cd7431e932657e6041645b2587589450ee60f2"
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
