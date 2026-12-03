cask "23step-overlay" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.4"
  sha256 arm:   "11213be6367d0aa76a39106a140bf752458b0b3b833b8eaf575a644b198f7d93",
         intel: "e8d40a193db266caa875d9d9072b30dcefb468924326a543046833b37ef63ab6"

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
