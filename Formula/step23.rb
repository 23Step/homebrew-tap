class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.27/23step_0.4.27_darwin_arm64.tar.gz"
      sha256 "869708f2d9abe92abff923e3840555462a9c77ec7a765a7d3442e8e97341c41d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.27/23step_0.4.27_darwin_amd64.tar.gz"
      sha256 "51d57ff34348590429a1313877776d411fe6fed329525d309d9ffeda63137ea9"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.27/23step_0.4.27_linux_arm64.tar.gz"
      sha256 "cc757cb4945af4d511dd0f83fc9ddac270a562ff7ca76afe38dbe9f5c55c6551"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.27/23step_0.4.27_linux_amd64.tar.gz"
      sha256 "cfc6bf79788480d6fe928b1fb40c0aa0e9ea0db5c582586694d3efd9fed2dee9"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
