cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version :latest
  sha256 :no_check

  url "https://api.23step.com/dist/23step-overlay-darwin-#{arch}.zip"
  name "23step Overlay"
  desc "Floating desktop HUD for live 23step cloud and local AI coding agents"
  homepage "https://23step.com/getting-started/desktop-overlay"

  auto_updates true
  depends_on macos: ">= :monterey"

  app "23step Overlay.app"

  zap trash: [
    "~/Library/Application Support/23step-desktop-overlay",
    "~/Library/Preferences/com.23step.overlay.plist",
    "~/Library/Saved Application State/com.23step.overlay.savedState",
  ]
end
