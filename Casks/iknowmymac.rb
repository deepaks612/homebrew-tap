cask "iknowmymac" do
  version "2.0.0,223"
  sha256 "32766d9fd372845a6a92c850b1f3854b1a2dd802c857646ae971c019dfbb4f5b"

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
