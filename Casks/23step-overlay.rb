cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.4"
  sha256 arm:   "3f7b743a3c1bede52af013737e1338276a0975535a1d5e14347da08bcb785156",
         intel: "e1978db5a4a008600db599a01d4d98b016e2ad0fe90244a8e28bed15c98c0450"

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
