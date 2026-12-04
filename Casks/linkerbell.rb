cask "linkerbell" do
  version "1.3.0"
  sha256 "bf646400d9755440c0e7c6e315a1e61c686c3392ddd5d65de02818139866af0a"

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
