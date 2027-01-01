cask "airfoil-reconnect" do
  version "1.1.0"
  sha256 "6aa7a46f636fadc4cdfa57d9e95b8308548b914ae81749e6ee2ee90899ee79a1"

  url "https://github.com/maelos-software/airfoil-reconnect/releases/download/v#{version}/Airfoil-Reconnect-#{version}.zip"
  name "Airfoil Reconnect"
  desc "Reconnects Sonos speakers that are connected in Airfoil but play no sound"
  homepage "https://github.com/maelos-software/airfoil-reconnect"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Airfoil Reconnect.app"

  uninstall quit: "com.maelos.airfoil-reconnect"

  zap trash: [
    "~/Library/Logs/airfoil-reconnect",
    "~/Library/Preferences/com.maelos.airfoil-reconnect.plist",
  ]
end
