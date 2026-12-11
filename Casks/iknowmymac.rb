cask "iknowmymac" do
  version "1.9.2,207"
  sha256 "968a34f700aedb828541c270d2e06a1382ba0c7a669c3f3970f75b80e72ba305"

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
