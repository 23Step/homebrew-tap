cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.18"
  sha256 arm:   "18cdf7f34d0429f8025aac28e78bd65e19fa58fb0351194c2ec5733bfdf0362a",
         intel: "b06e49b573f8bf3769ce76eb30ab5886c0f5c8fd0250dfabc9a0d252d9681900"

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
