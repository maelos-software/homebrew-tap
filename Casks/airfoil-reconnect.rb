cask "airfoil-reconnect" do
  version "1.0.0"
  sha256 "7ebffd5df86c830b4efe8c52d51d444509368539cb0c2b82c2add905a2f64445"

  url "https://github.com/maelos-software/airfoil-reconnect/releases/download/v#{version}/Airfoil-Reconnect-#{version}.zip"
  name "Airfoil Reconnect"
  desc "Reconnects Sonos speakers that are connected in Airfoil but play no sound"
  homepage "https://github.com/maelos-software/airfoil-reconnect"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Airfoil Reconnect.app"

  uninstall quit: "com.maelos.airfoil-reconnect"

  zap trash: [
    "~/Library/Logs/airfoil-reconnect",
    "~/Library/Preferences/com.maelos.airfoil-reconnect.plist",
  ]
end
