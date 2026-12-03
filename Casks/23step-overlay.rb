cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.7"
  sha256 arm:   "c42cbc120b59de3513b089f019d0daf0a271f2d7c05cce46918dc84dba2fd706",
         intel: "e6074897b5d1bdc1bc7ca3514e7270f7a6d33e678993e270a19725f7f8d48c1c"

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
