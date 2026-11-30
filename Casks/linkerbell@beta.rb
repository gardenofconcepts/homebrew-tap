cask "linkerbell@beta" do
  version "1.2.0-beta.4"
  sha256 "3eb19d8b3274c1ca5cc6921e8afafc91877029adce1650dc7d5489e16cc91117"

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
