cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.12"
  sha256 arm:   "76bac2153ae47962f2000659ca3198646714d72c17a7e2fa892953e17b98a061",
         intel: "088610959a7d429136bd732d5e2e5d44106b2116fc408c25a5081b36e2abd222"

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
