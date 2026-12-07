cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.10"
  sha256 arm:   "4da5e472fbfe245ce8527cc7399ecf8d3608295e4cfa6061a1569d81e77e96b1",
         intel: "6b54d6efc252989c9e74fa599f6d3669b4a496f3a950504cdbdf342f0e5c34eb"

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
