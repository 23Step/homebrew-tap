cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.23"
  sha256 arm:   "819daa8fe294ef758a1bd0929bfcacb182f73f1d3b5e604b9809e37f413586f7",
         intel: "f7c2e85c4eedafcda186be044ccb0c5a1c8eb2bc5293daa2d5f8dab54615e8bd"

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
