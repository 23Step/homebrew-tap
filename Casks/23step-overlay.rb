cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0.20261201193950"
  sha256 arm:   "bb833caa40e1abfd6b2a06002a3ba3c2eb5c7a41e3c95d781abe7dcd18103745",
         intel: "5021e02704b04887f71bfa738ec4fa1be4d9a6a6f6ffd914c42dea7223f979d4"

  url "https://api.23step.com/dist/releases/#{version}/23step-overlay_#{version}_darwin_#{arch}.zip"
  name "23step Overlay"
  desc "Floating desktop HUD for live 23step cloud and local AI coding agents"
  homepage "https://23step.com/getting-started/desktop-overlay"

  livecheck do
    url "https://api.23step.com/dist/manifest.json"
    strategy :json do |json|
      json["release_id"]
    end
  end

  depends_on macos: :ventura

  app "23step Overlay.app"

  zap trash: [
    "~/Library/Application Support/23step-desktop-overlay",
    "~/Library/Preferences/com.23step.overlay.plist",
    "~/Library/Saved Application State/com.23step.overlay.savedState",
  ]
end
