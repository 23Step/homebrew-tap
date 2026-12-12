cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.21"
  sha256 arm:   "c66b4af9d303b50707bbed8f9fa9d0a09625caaa87cb8a287a738660e9bbec91",
         intel: "cbde30e28da774009337d4e51a86d2cf051a8dcf3c586733b9e59bd3bdd9d770"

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
