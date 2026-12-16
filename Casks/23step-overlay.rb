cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.26"
  sha256 arm:   "94ecc5f006386c37a1af931fb18af94d0bf08500cda716809f8d82ce923822c4",
         intel: "182aec902351f3d7098bac47160b23a9c4abf218eebd50438289e5aa04f61e2c"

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
