cask "allternit" do
  arch arm: "arm64", intel: "x64"

  version "1.1.34"
  sha256 arm:   "18dff96a081910638e5377f6d8df0e3a64f3bac7e7af689a015ab962f73b8faa",
         intel: "095eb3f1998fce65817fdd6d7b55116fef889b32e519832294200cbd678fa59e"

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
