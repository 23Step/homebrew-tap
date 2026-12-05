cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.1"
  sha256 arm:   "ea5159b2b7be6677c463c938aa3214e930a0e0571b1f9161f5edb3005fed5bee",
         intel: "a1f73d683fa38d9bf1a17849c60a3b15a5c6dbcbb219e8cbdd75e3f68b3f69da"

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
