cask "allternit" do
  arch arm: "arm64", intel: "x64"

  version "1.1.31"
  sha256 arm:   "27f13f924bff0528e26ba386a45f0fab998a678c174cb1f2d5222408a1ff7d71",
         intel: "f867c28871f166638a8c47fb45f7fa5c9508e46dd7d7875794b768818d87f97b"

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
