class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.8/23step_0.4.8_darwin_arm64.tar.gz"
      sha256 "13e412fd8eeb9b8805c6af768f20a1bea2b19fbe01fa83dca4eead96e186c763"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.8/23step_0.4.8_darwin_amd64.tar.gz"
      sha256 "a4ac665caa61f3ce7ffa459de027fa1de203cd1c1a0714106d678c80e390246c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.8/23step_0.4.8_linux_arm64.tar.gz"
      sha256 "2c8ed71029b7441598694713ac00e29b1f601343c359d5eec3dece4bff86fbca"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.8/23step_0.4.8_linux_amd64.tar.gz"
      sha256 "c806ebcbfca58d922e659055c2015f00ca62e1e756c079915b4fdac13aaf08f4"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
