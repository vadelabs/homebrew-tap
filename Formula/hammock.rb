class Hammock < Formula
  desc "Record, edit and export Hammock videos from the command line"
  homepage "https://hammock.video"
  version "2026.12.19-1"

  # Linux only. On a Mac the cask ships the CLI inside Hammock.app
  # (`brew install --cask vadelabs/tap/hammock`); a formula on the Mac too
  # would claim the same bin/hammock link. The macOS URL stays so the formula
  # still loads there; `depends_on :linux` refuses the install with a reason.
  depends_on :linux

  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.19-1/hammock-darwin-arm64"
      sha256 "a6ce5021faa1c2d3df1c886e4cf142afc3871e9c6facd91e90f7d8537fb2349e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.19-1/hammock-linux-arm64"
      sha256 "75ba103cf64feaa94af781d1b07ed5ae792ef1bccd51d29cead29391cb227819"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.19-1/hammock-linux-amd64"
      sha256 "d9d97afaf5d66e228c429109585bf0511a994778078a3822bb19adf143bd2da0"
    end
  end

  def install
    bin.install Dir["hammock-*"].first => "hammock"
  end

  test do
    assert_match "hammock", shell_output("#{bin}/hammock version")
  end
end
