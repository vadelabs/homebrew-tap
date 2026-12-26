cask "orbit" do
  version "2026.1226.1"
  sha256 "75963b19e24ddc0c7290df0b4386db5e337426178e254b04a7a48bc8aae197ac"

  url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-desktop-v2026.1226.1/Orbit-2026.1226.1-arm64.dmg"
  name "Orbit"
  desc "Explore, build and ship apps from a window of its own"
  homepage "https://orbitapps.io"

  depends_on arch: :arm64
  depends_on macos: :ventura
  auto_updates true

  app "Orbit.app"
  # The CLI rides inside the app, built at the app's version.
  binary "#{appdir}/Orbit.app/Contents/MacOS/orbit-cli", target: "orbit"


  # Everything Orbit keeps on this Mac: the window's place, the sign-in and
  # the local server's copy of the person's apps.
  zap trash: [
    "~/Library/Application Support/io.orbitapps.desktop",
    "~/Library/Application Support/io.orbitapps.orbitd",
    "~/Library/Caches/io.orbitapps.desktop",
    "~/Library/Preferences/io.orbitapps.desktop.plist",
    "~/Library/WebKit/io.orbitapps.desktop",
  ]
end
