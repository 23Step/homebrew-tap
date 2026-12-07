cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.11"
  sha256 arm:   "fdd47b1d182f8c6b1b3570157d7d506146f33bcfdc119db1e551883a324c73b5",
         intel: "263b855bf30c151c43ad6bc9bdc02cd659720db39f6b23083afd78ce6ba8e82b"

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
