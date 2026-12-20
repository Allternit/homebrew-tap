cask "allternit" do
  arch arm: "arm64", intel: "x64"

  version "1.1.35"
  sha256 arm:   "52c97ab5ce3f4b9700ba2e19e4b6b6436f09dca909bf350e55968d6ef81ceca2",
         intel: "40e822fb7a783018c112e95a7771986077f173e29e12a7ece3d90d5c76d8cd0e"

  url "https://github.com/Allternit/desktop/releases/download/v#{version}/Allternit-Desktop-#{version}-#{arch}.dmg"
  name "Allternit Desktop"
  desc "AI-powered autonomous coding platform with local execution"
  homepage "https://allternit.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Allternit Desktop.app"

  zap trash: [
    "~/Library/Application Support/@allternit/desktop",
    "~/Library/Caches/com.allternit.desktop",
    "~/Library/Caches/com.allternit.desktop.ShipIt",
    "~/Library/Preferences/com.allternit.desktop.plist",
    "~/Library/Saved Application State/com.allternit.desktop.savedState",
  ]

  caveats "To update, run: brew upgrade --cask allternit"
end
