cask "iknowmymac" do
  version "2.0.1,225"
  sha256 "0649b1ebbdd85426ff364e5d75fd356cf31a49d08d14d6e4622e71bd579d5dab"

  url "https://iknowmymac.com/downloads/iKnowMyMac-#{version.csv.first}-#{version.csv.second}.dmg"
  name "iKnowMyMac"
  desc "System monitor that watches, remembers and explains what is running"
  homepage "https://iknowmymac.com/"

  livecheck do
    url "https://iknowmymac.com/appcast.xml"
    strategy :sparkle do |item|
      "#{item.short_version},#{item.version}"
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "iKnowMyMac.app"
  binary "#{appdir}/iKnowMyMac.app/Contents/Helpers/iknowmymac", target: "ikmm"

  uninstall quit: "com.gs.iknowmymac"

  zap trash: [
    "~/Library/Application Support/com.gs.iknowmymac",
    "~/Library/Application Support/iKnowMyMac",
    "~/Library/Caches/com.gs.iknowmymac",
    "~/Library/HTTPStorages/com.gs.iknowmymac",
    "~/Library/HTTPStorages/com.gs.iknowmymac.binarycookies",
    "~/Library/Preferences/com.gs.iknowmymac.plist",
    "~/Library/Saved Application State/com.gs.iknowmymac.savedState",
    "~/Library/WebKit/com.gs.iknowmymac",
  ]
end
