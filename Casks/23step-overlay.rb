cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.24"
  sha256 arm:   "8be473a4e7f3cc55c504d6fcb23e9168721152562ec9651051e038d083ae71e5",
         intel: "796e8ae0d5feecf8b1dd143d2cad6b0702711d553540096b0ac6ab007dd69338"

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
