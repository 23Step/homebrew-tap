class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.9/23step_0.4.9_darwin_arm64.tar.gz"
      sha256 "0510045c72ad69d1546b14a5aeef807d0577ebe0a09216913bb73e80ce0ccd5a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.9/23step_0.4.9_darwin_amd64.tar.gz"
      sha256 "e29b9819d144f45c57a697963328e1ce72dc72acce015125c31bd13ca1cfd701"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.9/23step_0.4.9_linux_arm64.tar.gz"
      sha256 "496944c4ebc3335ca4741a7b96ed113dec2a893222987e26c1c102310dbc2791"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.9/23step_0.4.9_linux_amd64.tar.gz"
      sha256 "b06a0a9389049657b38b957e562ab82b248336bb9af40b5c8220eb82877c3dcc"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
