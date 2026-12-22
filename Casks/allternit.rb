cask "allternit" do
  arch arm: "arm64", intel: "x64"

  version "1.1.37"
  sha256 arm:   "88a4c3c4f346a26e6830f10347ce583385b75aa95eaa76e19490a4ae21ed98d2",
         intel: "d878a124cb3986d26c108b2d5913fc8fd133c7a648f503936366e1f3f4fddd2b"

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
