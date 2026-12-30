class Hammock < Formula
  desc "Record, edit and export Hammock videos from the command line"
  homepage "https://hammock.video"
  version "2026.12.30-1"

  # Linux only. On a Mac the cask ships the CLI inside Hammock.app
  # (`brew install --cask vadelabs/tap/hammock`); a formula on the Mac too
  # would claim the same bin/hammock link. The macOS URL stays so the formula
  # still loads there; `depends_on :linux` refuses the install with a reason.
  depends_on :linux

  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.30-1/hammock-darwin-arm64"
      sha256 "7eea96e7c53a6c56639d89f4b137259c435339ed9e1ffaa512328923740254c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.30-1/hammock-linux-arm64"
      sha256 "9715aaa3940f2c861288812026036a8bc8ac0081123f615ed4aed06cf4033c92"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.30-1/hammock-linux-amd64"
      sha256 "2c2d031276a573d30a33e4bf05a5bb97985ce1ccbef43e056c8c4ed642f8c4dd"
    end
  end

  def install
    bin.install Dir["hammock-*"].first => "hammock"
  end

  test do
    assert_match "hammock", shell_output("#{bin}/hammock version")
  end
end
