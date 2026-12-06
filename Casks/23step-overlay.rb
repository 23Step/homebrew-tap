cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.6"
  sha256 arm:   "50643de9024dee15826db7489542b5eafae32f4db6be0ac88f39c0f5e8c57815",
         intel: "f94c85bb935549180e3914668fc87f1b7d5dd57840c8e0dcd356df0a649f4ecb"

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
