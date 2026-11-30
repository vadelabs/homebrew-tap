class Hammock < Formula
  desc "Record, edit and export Hammock videos from the command line"
  homepage "https://hammock.video"
  version "2026.11.30-2"

  # Linux only. On a Mac the cask ships the CLI inside Hammock.app
  # (`brew install --cask vadelabs/tap/hammock`); a formula on the Mac too
  # would claim the same bin/hammock link. The macOS URL stays so the formula
  # still loads there; `depends_on :linux` refuses the install with a reason.
  depends_on :linux

  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.11.30-2/hammock-darwin-arm64"
      sha256 "c9a2be0d83b5b173b427be9b978a91f92de69c5f52628de5fb5fc138d9d22ca8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.11.30-2/hammock-linux-arm64"
      sha256 "4262d4ae089b59b47f31363250500242057a367b02edd3f15f5e9378f9cea3f6"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.11.30-2/hammock-linux-amd64"
      sha256 "436eb1b207d10d4d933aafefa407ce81fad8805712cf90f6296a73902b940e67"
    end
  end

  def install
    bin.install Dir["hammock-*"].first => "hammock"
  end

  test do
    assert_match "hammock", shell_output("#{bin}/hammock version")
  end
end
