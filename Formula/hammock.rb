class Hammock < Formula
  desc "Record, edit and export Hammock videos from the command line"
  homepage "https://hammock.video"
  version "2026.11.30-3"

  # Linux only. On a Mac the cask ships the CLI inside Hammock.app
  # (`brew install --cask vadelabs/tap/hammock`); a formula on the Mac too
  # would claim the same bin/hammock link. The macOS URL stays so the formula
  # still loads there; `depends_on :linux` refuses the install with a reason.
  depends_on :linux

  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.11.30-3/hammock-darwin-arm64"
      sha256 "4c9ac2e7ace58428bdfd3a1dfc83f73fb47b49a25807fca4296399ea7ae991ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.11.30-3/hammock-linux-arm64"
      sha256 "2cc1ba5902fbcb4b998edb06f25cc61c4b1daf12599381336c6845af45fd9712"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.11.30-3/hammock-linux-amd64"
      sha256 "428007e1b610585c524466c7fc4780b74a7cb5e54e7969a28d3f79d7cd01f13e"
    end
  end

  def install
    bin.install Dir["hammock-*"].first => "hammock"
  end

  test do
    assert_match "hammock", shell_output("#{bin}/hammock version")
  end
end
