cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.2"
  sha256 arm:   "1f4c9c335372a89fc7059d9eebf04ebe343553d2c8126974cc3dba37e284cfa8",
         intel: "ef567de5b87a6cae4e80006c931f0d9e339925ed3e649af9aab315ddc976b5fe"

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
