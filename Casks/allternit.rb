cask "allternit" do
  arch arm: "arm64", intel: "x64"

  version "1.1.38"
  sha256 arm:   "6543424137e95c271865056e7b7cf624532f615e1a2074f9bea985c67e4cd917",
         intel: "da53c81e51b407f6c94288232b948e6a0ffc15600894496e22b121fd52e32728"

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
