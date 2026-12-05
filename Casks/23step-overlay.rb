cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.0"
  sha256 arm:   "74aedd899402431369830774c0ef423987fdf253a807d83a4e15dd042b72d962",
         intel: "8826bb9289b7b7d2bde40155f9620c206c8c0370ac10b1eefb2de9109fdafd4f"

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
