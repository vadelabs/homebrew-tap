class Hammock < Formula
  desc "Record, edit and export Hammock videos from the command line"
  homepage "https://hammock.video"
  version "2026.12.20-2"

  # Linux only. On a Mac the cask ships the CLI inside Hammock.app
  # (`brew install --cask vadelabs/tap/hammock`); a formula on the Mac too
  # would claim the same bin/hammock link. The macOS URL stays so the formula
  # still loads there; `depends_on :linux` refuses the install with a reason.
  depends_on :linux

  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.20-2/hammock-darwin-arm64"
      sha256 "2110a9e34d1e63c26f8232b25c0694552919f468a2df3a71dc56054428b553b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.20-2/hammock-linux-arm64"
      sha256 "42c38faa769ca2038be671cc28979c7a8d2266e16b3fe15b4e66db384ee659b1"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.20-2/hammock-linux-amd64"
      sha256 "ab4b5da752409d07bd75b58ab1905a48088952929d77d74dde01038d2731eaf8"
    end
  end

  def install
    bin.install Dir["hammock-*"].first => "hammock"
  end

  test do
    assert_match "hammock", shell_output("#{bin}/hammock version")
  end
end
