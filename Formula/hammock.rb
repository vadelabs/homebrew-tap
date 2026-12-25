class Hammock < Formula
  desc "Record, edit and export Hammock videos from the command line"
  homepage "https://hammock.video"
  version "2026.12.25-1"

  # Linux only. On a Mac the cask ships the CLI inside Hammock.app
  # (`brew install --cask vadelabs/tap/hammock`); a formula on the Mac too
  # would claim the same bin/hammock link. The macOS URL stays so the formula
  # still loads there; `depends_on :linux` refuses the install with a reason.
  depends_on :linux

  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.25-1/hammock-darwin-arm64"
      sha256 "51301c7872c2e5df83f99261d8777aa4f0b6c3f6ffe80ff07a4559f921ce59ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.25-1/hammock-linux-arm64"
      sha256 "d361395a1b1304473836a94a8ba391624148608f1809e45c6be1a4c5a7995a33"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.25-1/hammock-linux-amd64"
      sha256 "e61a813b96b0abb092d4cab9a83216209258f66299346529ad258f9512ee9827"
    end
  end

  def install
    bin.install Dir["hammock-*"].first => "hammock"
  end

  test do
    assert_match "hammock", shell_output("#{bin}/hammock version")
  end
end
