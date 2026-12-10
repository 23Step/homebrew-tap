cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.17"
  sha256 arm:   "60ff3222596eb9089f24064aa89bf285f57f1d43feb7d4019ce0f611a80642ac",
         intel: "95387f97b163ee00c3bf27783d1eca87d279be4a8e1c4dc04967ba03164d934f"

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
