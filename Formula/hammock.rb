class Hammock < Formula
  desc "Record, edit and export Hammock videos from the command line"
  homepage "https://hammock.video"
  version "2026.12.22-1"

  # Linux only. On a Mac the cask ships the CLI inside Hammock.app
  # (`brew install --cask vadelabs/tap/hammock`); a formula on the Mac too
  # would claim the same bin/hammock link. The macOS URL stays so the formula
  # still loads there; `depends_on :linux` refuses the install with a reason.
  depends_on :linux

  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.22-1/hammock-darwin-arm64"
      sha256 "f88451d3f4b5683a29a1361251024dc56927f0dc7c42f92f42e352e76045eb39"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.22-1/hammock-linux-arm64"
      sha256 "88aeecde08f513a1b6b15cb91d1c622b584e0bb2ae524aa575badf497196d8c3"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.22-1/hammock-linux-amd64"
      sha256 "66ecffabd3d97c744c04a15fd669ddbe16f6a6c480644d8047ddd995e9f1b67f"
    end
  end

  def install
    bin.install Dir["hammock-*"].first => "hammock"
  end

  test do
    assert_match "hammock", shell_output("#{bin}/hammock version")
  end
end
