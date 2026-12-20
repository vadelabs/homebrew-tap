class Orbit < Formula
  desc "Control and build Orbit apps from the command line"
  homepage "https://orbitapps.io"
  version "2026.12.20-1"

  # macOS: Apple Silicon only (Intel Macs are not built).
  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-cli-v2026.12.20-1/orbit-darwin-arm64"
      sha256 "5986a9861bd7539cd311d416de4ff63c3f57b67e82e74a4027bbeeb8338eab30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-cli-v2026.12.20-1/orbit-linux-arm64"
      sha256 "c5f5d5cc0fd3868c911febde010418aec707e4e9209de9262780bba80a3ba433"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-cli-v2026.12.20-1/orbit-linux-amd64"
      sha256 "ec891b5d6463d466a08dc02a8cfb35b2dfcc7371090237ea3d44f12b0d454689"
    end
  end

  def install
    bin.install Dir["orbit-*"].first => "orbit"
  end

  test do
    assert_match "orbit", shell_output("#{bin}/orbit version")
  end
end
