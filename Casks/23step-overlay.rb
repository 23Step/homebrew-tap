cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.8"
  sha256 arm:   "d1a5fc057cdf9d13ae441b5adbcaebc78b6abbc4838ef6225bda84e6234ec09a",
         intel: "35e8408b3725ec0545029101ccd03022ebf5ecd98e427318d7f5c0b8cfe2364f"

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
