class Orbit < Formula
  desc "Control and build Orbit apps from the command line"
  homepage "https://orbitapps.io"
  version "2026.11.30-1"

  # macOS: Apple Silicon only (Intel Macs are not built).
  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-cli-v2026.11.30-1/orbit-darwin-arm64"
      sha256 "22bf65561949b94933c99ff4ba15c9e18bb87047075e715d31d3cc772f17d032"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-cli-v2026.11.30-1/orbit-linux-arm64"
      sha256 "79faddf6469184ca0999d0a421fe12d4d3849217cbe5ac6feade420325f3d3d0"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-cli-v2026.11.30-1/orbit-linux-amd64"
      sha256 "acd5cdd9d67e0ada4781d0426fd462aadce9036b363a9bf907096cc89d92f9cd"
    end
  end

  def install
    bin.install Dir["orbit-*"].first => "orbit"
  end

  test do
    assert_match "orbit", shell_output("#{bin}/orbit version")
  end
end
