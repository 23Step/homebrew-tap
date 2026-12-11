cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.20"
  sha256 arm:   "0f0faa96603fba32e91fdcae7c52fd23f9b449c01ce3b4f7835697b2630cd9c0",
         intel: "903f4a5721a911c736007afbe28c89bde0cd6b52396c76a1f0c7714b0210153c"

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
