cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0.20261201010854"
  sha256 arm:   "0045e3283c3ba05036a68957af5c64544fac62a4b8e1f8b854c38e7eb1cde196",
         intel: "52d2df80116736932780e440d9a241f79b50629ebe0503a1338f4ae12341634e"

  url "https://api.23step.com/dist/releases/0.2.0.20261201010854/23step-overlay_0.2.0.20261201010854_darwin_#{arch}.zip"
  name "23step Overlay"
  desc "Floating desktop HUD for live 23step cloud and local AI coding agents"
  homepage "https://23step.com/getting-started/desktop-overlay"

  auto_updates true
  depends_on macos: :monterey

  app "23step Overlay.app"

  zap trash: [
    "~/Library/Application Support/23step-desktop-overlay",
    "~/Library/Preferences/com.23step.overlay.plist",
    "~/Library/Saved Application State/com.23step.overlay.savedState",
  ]
end
