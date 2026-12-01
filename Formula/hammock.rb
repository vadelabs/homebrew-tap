class Hammock < Formula
  desc "Record, edit and export Hammock videos from the command line"
  homepage "https://hammock.video"
  version "2026.12.01-1"

  # Linux only. On a Mac the cask ships the CLI inside Hammock.app
  # (`brew install --cask vadelabs/tap/hammock`); a formula on the Mac too
  # would claim the same bin/hammock link. The macOS URL stays so the formula
  # still loads there; `depends_on :linux` refuses the install with a reason.
  depends_on :linux

  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.01-1/hammock-darwin-arm64"
      sha256 "6f53e230522362cbcf8d1f864d39b60be4918dad226cc14ff25966a186428e6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.01-1/hammock-linux-arm64"
      sha256 "446bd3cf935bea28cbfb67736b1c4957ab01e93ba1dde896af06f517cec8c1e3"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.01-1/hammock-linux-amd64"
      sha256 "07de40527df7255bef50e4eaadf42e195b393a15ad9fbf71355579050ec3e80f"
    end
  end

  def install
    bin.install Dir["hammock-*"].first => "hammock"
  end

  test do
    assert_match "hammock", shell_output("#{bin}/hammock version")
  end
end
