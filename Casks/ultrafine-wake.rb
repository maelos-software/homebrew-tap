cask "ultrafine-wake" do
  version "1.0.0"
  sha256 "0014ededdb776668e0c5a196df71f14034887d7c2f9b25f18db1f9c1cf3d3897"

  url "https://github.com/maelos-software/ultrafine-wake/releases/download/v#{version}/UltraFine-Wake-#{version}.zip"
  name "UltraFine Wake"
  desc "Sets the brightness of LG UltraFine monitors again after an unlock"
  homepage "https://github.com/maelos-software/ultrafine-wake"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "UltraFine Wake.app"

  uninstall quit: "com.maelos.ultrafine-wake"

  zap trash: [
    "~/Library/Logs/ultrafine-wake",
    "~/Library/Preferences/com.maelos.ultrafine-wake.plist",
  ]
end
