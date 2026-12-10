cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.19"
  sha256 arm:   "a8f8b87257767dbb418b2c696fb3fc0e9ac6a421102848a8e78e598ab352c449",
         intel: "d3f03369c82c2f88d8fa4134bbf827520cd5e271245a49b833fdb4d6b9964a83"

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
