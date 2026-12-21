class Hammock < Formula
  desc "Record, edit and export Hammock videos from the command line"
  homepage "https://hammock.video"
  version "2026.12.21-1"

  # Linux only. On a Mac the cask ships the CLI inside Hammock.app
  # (`brew install --cask vadelabs/tap/hammock`); a formula on the Mac too
  # would claim the same bin/hammock link. The macOS URL stays so the formula
  # still loads there; `depends_on :linux` refuses the install with a reason.
  depends_on :linux

  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.21-1/hammock-darwin-arm64"
      sha256 "855a529dfd45f4f151242a32a79799d3e00a53d4cad26bff223c7d329c2dff17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.21-1/hammock-linux-arm64"
      sha256 "33dbf9223ddec474afbaa05f52363c3b36cd5545a59fb408cf33a096b2f83e51"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.21-1/hammock-linux-amd64"
      sha256 "486fd2abfa81fbfe6746b014e0f63b8f9122ae7b1709a9babdde95b63e67e455"
    end
  end

  def install
    bin.install Dir["hammock-*"].first => "hammock"
  end

  test do
    assert_match "hammock", shell_output("#{bin}/hammock version")
  end
end
