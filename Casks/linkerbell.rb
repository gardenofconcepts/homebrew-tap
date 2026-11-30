cask "linkerbell" do
  version "1.2.2"
  sha256 "159b8249692de99b7e644565eb7b23bd1f24073ac9fb63636f0c0dd39162a984"

  url "https://github.com/gardenofconcepts/linkerbell/releases/download/v#{version}/LinkerBell-#{version}.dmg"
  name "LinkerBell"
  desc "Pick the browser, profile or window for every link"
  homepage "https://www.linkerbell.app/"

  livecheck do
    url "https://www.linkerbell.app/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version # skips the appcast's beta items
    end
  end

  auto_updates true
  conflicts_with cask: "linkerbell@beta"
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
