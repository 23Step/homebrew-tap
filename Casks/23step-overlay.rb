cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.25"
  sha256 arm:   "eed950ab87c498a6bcf2751de270280da2157c643626830a85ecfbec9fc01710",
         intel: "385560617d3c61466c0ea8de591722a10c9139cfb21caae7a9717f71e71eb023"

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
