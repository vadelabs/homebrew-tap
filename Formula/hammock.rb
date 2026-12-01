class Hammock < Formula
  desc "Record, edit and export Hammock videos from the command line"
  homepage "https://hammock.video"
  version "2026.12.01-2"

  # Linux only. On a Mac the cask ships the CLI inside Hammock.app
  # (`brew install --cask vadelabs/tap/hammock`); a formula on the Mac too
  # would claim the same bin/hammock link. The macOS URL stays so the formula
  # still loads there; `depends_on :linux` refuses the install with a reason.
  depends_on :linux

  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.01-2/hammock-darwin-arm64"
      sha256 "4a373917171eeec4d30df2dee2b21e3392ec71f33dd581a819004b12792720ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.01-2/hammock-linux-arm64"
      sha256 "f771af0e988938b1a27abbc89faa520086eeb6e9347c94fbefc917847cc2e399"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.01-2/hammock-linux-amd64"
      sha256 "09c47d0ff65a31b02adae8add96177bf3f070e304d0067ef622b4dc7c4f480d3"
    end
  end

  def install
    bin.install Dir["hammock-*"].first => "hammock"
  end

  test do
    assert_match "hammock", shell_output("#{bin}/hammock version")
  end
end
