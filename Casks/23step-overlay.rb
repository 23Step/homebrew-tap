cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0.20261201044929"
  sha256 arm:   "b577ae40eccf26fd1e31f1aeaa02ae0897207d6d7f847d5196ab10c4e4467ae8",
         intel: "93b4e4190a77c51d6079a6dd540a30eaa8d5239ab2132ce9396343f282cca24e"

  url "https://api.23step.com/dist/releases/0.2.0.20261201044929/23step-overlay_0.2.0.20261201044929_darwin_#{arch}.zip"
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
