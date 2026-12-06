cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.3"
  sha256 arm:   "b67c820d3e8833ea86903ae2a72a9c503b256b78d27064fb05984c1301cf7915",
         intel: "5c7eca8d040a204ede5266ab2502e139c9ab28902dfb998c4e0eac00f16d7254"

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
