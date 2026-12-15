cask "openscout" do
  version "0.10.0"
  sha256 "9b436797ef428cab4e97377eeda034606df4a5bbe24ad54d879f84f82285245e"

  url "https://github.com/openscout-app/scout/releases/download/v#{version}/Scout-#{version}-arm64.dmg"
  name "Scout"
  desc "Local-first control plane for coordinating AI coding agents"
  homepage "https://openscout.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Scout.app"

  uninstall quit: [
    "app.openscout.desktop",
    "app.openscout.scout",
    "app.openscout.scout.menu",
  ]

  # Scout's broker and CLI share their durable state with the app, so this
  # deliberately leaves ~/.scout, ~/.openscout, and Application Support intact.
  zap trash: [
    "~/Library/Caches/app.openscout.desktop",
    "~/Library/Caches/app.openscout.scout",
    "~/Library/Caches/app.openscout.scout.menu",
    "~/Library/HTTPStorages/app.openscout.desktop",
    "~/Library/HTTPStorages/app.openscout.scout",
    "~/Library/HTTPStorages/app.openscout.scout.menu",
    "~/Library/HTTPStorages/app.openscout.scout.menu.binarycookies",
    "~/Library/Preferences/app.openscout.desktop.plist",
    "~/Library/Preferences/app.openscout.scout.menu.plist",
    "~/Library/Preferences/app.openscout.scout.plist",
    "~/Library/Saved Application State/app.openscout.desktop.savedState",
    "~/Library/Saved Application State/app.openscout.scout.menu.savedState",
    "~/Library/Saved Application State/app.openscout.scout.savedState",
    "~/Library/WebKit/app.openscout.scout",
  ]
end
