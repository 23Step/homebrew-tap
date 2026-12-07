cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.9"
  sha256 arm:   "058e0f5f65640e39beb1399d0e927f0974e55c581ba8ca24ba9e451534f3bed7",
         intel: "f9c0cbbce2dc05aeadbd51031a6f3bbf259f40e18fea8fbdbd44a4dc820337c6"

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
