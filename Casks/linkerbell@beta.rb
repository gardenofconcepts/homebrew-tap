cask "linkerbell@beta" do
  version "1.4.0-beta.1"
  sha256 "cfd8e3a5b7d04baf99ec9c62fc930230f5061c6e8f1e1df598c2890ca507b2da"

  url "https://github.com/gardenofconcepts/linkerbell/releases/download/v#{version}/LinkerBell-#{version}.dmg"
  name "LinkerBell Beta"
  desc "Pick the browser, profile or window for every link (beta versions)"
  homepage "https://www.linkerbell.app/"

  livecheck do
    url "https://www.linkerbell.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  conflicts_with cask: "linkerbell"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "LinkerBell.app"

  uninstall quit: "com.gardenofconcepts.linkerbell"

  zap trash: [
    "~/Library/Application Support/LinkerBell",
    "~/Library/Caches/com.gardenofconcepts.linkerbell",
    "~/Library/HTTPStorages/com.gardenofconcepts.linkerbell",
    "~/Library/Logs/LinkerBell.log",
    "~/Library/Preferences/com.gardenofconcepts.linkerbell.plist",
  ]
end
