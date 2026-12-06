cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.5"
  sha256 arm:   "7c77e130504f6c24e6c31a95f8a6cd140aa4dafdd83c2b6e40d7781a5f1b2297",
         intel: "08fadcfefcc9acf21c2024ffaed9469052da39144870ef8fcb1c2959b6cb54bf"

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
