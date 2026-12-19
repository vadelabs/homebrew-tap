class Orbit < Formula
  desc "Control and build Orbit apps from the command line"
  homepage "https://orbitapps.io"
  version "2026.12.19-1"

  # macOS: Apple Silicon only (Intel Macs are not built).
  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-cli-v2026.12.19-1/orbit-darwin-arm64"
      sha256 "fc893057e5403eacbe9eb78bf5c6ba74c5d1f3964d21c52de44909c9bac1272e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-cli-v2026.12.19-1/orbit-linux-arm64"
      sha256 "767bcb50814ec4afc9909bb3a79ba52c6ca00890def4cede852661eda996f696"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-cli-v2026.12.19-1/orbit-linux-amd64"
      sha256 "bdfbf3015d601c6f65be5fac825e6dc0c7cdbac4877d8d8e374a4314dfbbcdf8"
    end
  end

  def install
    bin.install Dir["orbit-*"].first => "orbit"
  end

  test do
    assert_match "orbit", shell_output("#{bin}/orbit version")
  end
end
