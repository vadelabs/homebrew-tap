class Hammock < Formula
  desc "Record, edit and export Hammock videos from the command line"
  homepage "https://hammock.video"
  version "2026.12.20-1"

  # Linux only. On a Mac the cask ships the CLI inside Hammock.app
  # (`brew install --cask vadelabs/tap/hammock`); a formula on the Mac too
  # would claim the same bin/hammock link. The macOS URL stays so the formula
  # still loads there; `depends_on :linux` refuses the install with a reason.
  depends_on :linux

  on_macos do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.20-1/hammock-darwin-arm64"
      sha256 "fc3d0d663a1d88a1252f379a237e4207e560ca8d17b3d39acc516c4ec085e049"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.20-1/hammock-linux-arm64"
      sha256 "fd511f463ea2dabeb6521ee548720df08550685016887a2171eeceb7c4ce7276"
    end
    on_intel do
      url "https://github.com/vadelabs/homebrew-tap/releases/download/hammock-cli-v2026.12.20-1/hammock-linux-amd64"
      sha256 "1f701ee6ecf2c9994ef5f51c3c33c349330e02045cc31d5eea0714f06d079093"
    end
  end

  def install
    bin.install Dir["hammock-*"].first => "hammock"
  end

  test do
    assert_match "hammock", shell_output("#{bin}/hammock version")
  end
end
