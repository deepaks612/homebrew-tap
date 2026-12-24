cask "iknowmymac" do
  version "2.0.2,229"
  sha256 "e6194d9f7520466318569a5447aba969d748bd7b7eadf92a0880fb0f6e8c4c2f"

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
