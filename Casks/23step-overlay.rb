cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.13"
  sha256 arm:   "ef14b9a367d6eaa6e4c4bb787f6376665991214bd362dcb2b52c61cfc2f92b7e",
         intel: "9be15bc0199dcd2e9781145e5ff183b743a7c46febe53006075c1491e995a412"

  url "https://github.com/23Step/23step/releases/download/v#{version}/23step-overlay_#{version}_darwin_#{arch}.zip",
      verified: "github.com/23Step/23step/"
  name "23step Overlay"
  desc "Floating desktop HUD for live 23step cloud and local AI coding agents"
  homepage "https://open.23step.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "23step Overlay.app"

  zap trash: [
    "~/Library/Application Support/23step-desktop-overlay",
    "~/Library/Preferences/com.23step.overlay.plist",
    "~/Library/Saved Application State/com.23step.overlay.savedState",
  ]
end
