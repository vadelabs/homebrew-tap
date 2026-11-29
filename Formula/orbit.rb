class Orbit < Formula
  desc "Control and build Orbit apps from the command line"
  homepage "https://orbitapps.io"
  version "2026.11.29-1"

  # macOS: Apple Silicon only (Intel Macs are not built).
  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-cli-v2026.11.29-1/orbit-darwin-arm64"
      sha256 "10f0cf0fcb533ed72767cefe7f71c3daea0823fc49869cce14f10695b1a48384"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-cli-v2026.11.29-1/orbit-linux-arm64"
      sha256 "43a7eb7b068a9e9d0ad7f14150b14e69c273e017631463f7530b59213032142d"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-cli-v2026.11.29-1/orbit-linux-amd64"
      sha256 "080ca2cfea010e9bf7f5ccf7dd976dcaffbf8b327d3f1883fd84ae40f0476785"
    end
  end

  def install
    bin.install Dir["orbit-*"].first => "orbit"
  end

  test do
    assert_match "orbit", shell_output("#{bin}/orbit version")
  end
end
