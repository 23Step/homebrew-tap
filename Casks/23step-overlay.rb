cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.8"
  sha256 arm:   "64a2cd459067567ae08a1df40064a2a7eab7f356732ec739efe7ac0970ff58ad",
         intel: "633e8017dfc25686457f9a3704c0545bddf5400ad804cb4d7c6378225e9f9372"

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
