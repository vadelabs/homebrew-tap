class Hammock < Formula
  desc "Record, edit and export Hammock videos from the command line"
  homepage "https://hammock.video"
  version "2026.11.30-1"

  # Linux only. On a Mac the cask ships the CLI inside Hammock.app
  # (`brew install --cask vadelabs/tap/hammock`); a formula on the Mac too
  # would claim the same bin/hammock link. The macOS URL stays so the formula
  # still loads there; `depends_on :linux` refuses the install with a reason.
  depends_on :linux

  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.11.30-1/hammock-darwin-arm64"
      sha256 "a82b297c9139449b38e23dcd5839422cd529a87d9563002d1fb12998ccd730be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.11.30-1/hammock-linux-arm64"
      sha256 "1ad5e2e92499cebb5e85a62c592dc062787ef3dd93c46b9e00a6ca33360ab565"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.11.30-1/hammock-linux-amd64"
      sha256 "903bf31638a7adfc1d2f36ae2153cf297c9c4810d71e3d2badb3df743c203aa2"
    end
  end

  def install
    bin.install Dir["hammock-*"].first => "hammock"
  end

  test do
    assert_match "hammock", shell_output("#{bin}/hammock version")
  end
end
