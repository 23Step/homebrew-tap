class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.1/23step_0.4.1_darwin_arm64.tar.gz"
      sha256 "d176493e12fe24f32106217a8322739e632e2dcfd78989294d570e7f764a7939"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.1/23step_0.4.1_darwin_amd64.tar.gz"
      sha256 "076f5271494a3cb4c89a7e44f927f3ecf4087a4bbb427bbcf2e0171fd6ac517f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.1/23step_0.4.1_linux_arm64.tar.gz"
      sha256 "d76e0c589ebee2332c7839bb4e279080e8a90f81b2bc5b70e2b9eaeb2b1fb9c5"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.1/23step_0.4.1_linux_amd64.tar.gz"
      sha256 "9cf63b35f19c208d42cb3280c9af1b8d1f5ed9098b73d44f7aa422a81fa3cccc"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
