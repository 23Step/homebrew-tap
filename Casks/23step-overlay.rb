cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.6"
  sha256 arm:   "38552290118afb2aae7c74d61474bbd414a6cbda8ea7b75e9da76d7f989b4a39",
         intel: "eee16d28e55c6fd35dd9267ddbf1578fa92220efec7eed27183e7e80ad15a6b1"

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
