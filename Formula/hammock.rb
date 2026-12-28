class Hammock < Formula
  desc "Record, edit and export Hammock videos from the command line"
  homepage "https://hammock.video"
  version "2026.12.28-1"

  # Linux only. On a Mac the cask ships the CLI inside Hammock.app
  # (`brew install --cask vadelabs/tap/hammock`); a formula on the Mac too
  # would claim the same bin/hammock link. The macOS URL stays so the formula
  # still loads there; `depends_on :linux` refuses the install with a reason.
  depends_on :linux

  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.28-1/hammock-darwin-arm64"
      sha256 "b288075a8c7838d51a19ff21ad2b758550058f5ce4af00f4c41eeb4c34594fe7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.28-1/hammock-linux-arm64"
      sha256 "6e38cd0df29f5537e7723aae3f28942bbdbe920924eed8b940be98f403226928"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.28-1/hammock-linux-amd64"
      sha256 "5ec2a982d2b3dd94dd423963081218e5c413edfd918dbdbe354fe204eefab248"
    end
  end

  def install
    bin.install Dir["hammock-*"].first => "hammock"
  end

  test do
    assert_match "hammock", shell_output("#{bin}/hammock version")
  end
end
