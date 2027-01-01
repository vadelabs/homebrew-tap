class Orbit < Formula
  desc "Control and build Orbit apps from the command line"
  homepage "https://orbitapps.io"
  version "2027.01.01-1"

  # macOS: Apple Silicon only (Intel Macs are not built).
  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-cli-v2027.01.01-1/orbit-darwin-arm64"
      sha256 "e64ed7db54723003bb7aeefb1c582359e449c3bb480cf31ad7db569ac627de61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-cli-v2027.01.01-1/orbit-linux-arm64"
      sha256 "12f87aeacb2a22586eda278d7db09b35f1ebe9caa160d4d691f27cede846617d"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-cli-v2027.01.01-1/orbit-linux-amd64"
      sha256 "a668c6768be5e47a3158e30d1ead4200e24b9cc8f845776a8b102a84b891bd4e"
    end
  end

  def install
    bin.install Dir["orbit-*"].first => "orbit"
  end

  test do
    assert_match "orbit", shell_output("#{bin}/orbit version")
  end
end
