cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.5"
  sha256 arm:   "16d021a340c62c016273f464084985794271559d632c8214ade05ae276b41e1c",
         intel: "6b0f400c5a6b5190bc7e37336efc5299bec072276829d470c5f87a6c137dbe71"

  url "https://github.com/23Step/23step/releases/download/v#{version}/23step-overlay_#{version}_darwin_#{arch}.zip",
      verified: "github.com/23Step/23step/"
  name "23step Overlay"
  desc "Floating desktop HUD for live 23step cloud and local AI coding agents"
  homepage "https://open.23step.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "23step Overlay.app"

  zap trash: [
    "~/Library/Application Support/23step-desktop-overlay",
    "~/Library/Preferences/com.23step.overlay.plist",
    "~/Library/Saved Application State/com.23step.overlay.savedState",
  ]
end
