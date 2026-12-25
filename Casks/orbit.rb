cask "orbit" do
  version "2026.1225.1"
  sha256 "b16de3937d7efe36f335af7725a03d1ae36e2d92b12c46afbe32adf793b68065"

  url "https://github.com/vadelabs/homebrew-tap/releases/download/orbit-desktop-v2026.1225.1/Orbit-2026.1225.1-arm64.dmg"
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
