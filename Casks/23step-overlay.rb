cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0.20261201082841"
  sha256 arm:   "63d03b786ef525a8dff2167032f9c31b06e3750387489101f679318bef5cf65c",
         intel: "b3c3978a6271df2fd6a713cecaa6088e5b995ee5937b8dab0138b4b8c6b0fae6"

  url "https://api.23step.com/dist/releases/0.2.0.20261201082841/23step-overlay_0.2.0.20261201082841_darwin_#{arch}.zip"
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
