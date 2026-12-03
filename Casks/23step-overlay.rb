cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.3"
  sha256 arm:   "ee9a3f6e8094c0d0e4a0b41ed18977ba32b0e839397cc5c0a5aa98288c9f9e2d",
         intel: "0263dd6f6fca011017ec898a21df90c8be14611788e70465e18023164b719bf7"

  url "https://github.com/23Step/23step/releases/download/v#{version}/23step-overlay_#{version}_darwin_#{arch}.zip",
      verified: "github.com/23Step/23step/"
  name "23step Overlay"
  desc "Floating desktop HUD for live 23step cloud and local AI coding agents"
  homepage "https://open.23step.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "23step Overlay.app"

  zap trash: [
    "~/Library/Application Support/23step-desktop-overlay",
    "~/Library/Preferences/com.23step.overlay.plist",
    "~/Library/Saved Application State/com.23step.overlay.savedState",
  ]
end
