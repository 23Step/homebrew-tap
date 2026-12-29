cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.27"
  sha256 arm:   "8287a8dab9f33e3553078b3b402e50550d9613f5ae19e7a925917cc1478f40eb",
         intel: "2adb8dbf231eb60b5bf5ff62cd1e2e9bc87d2ec6a878ed3017e9572134c58540"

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
