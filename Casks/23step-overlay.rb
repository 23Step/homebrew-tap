cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.22"
  sha256 arm:   "b9143327a2af3d7972b7d9910f41f0f35757a18fb5fc878b749fce7dcb09ee8c",
         intel: "d17b9004c9ed1ebfbee647b99b977d5f453c8851e0771e978caedde6e71e559b"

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
