class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.19/23step_0.4.19_darwin_arm64.tar.gz"
      sha256 "38afa0ccfab8295d71107d3fd0466643706b4d3eff34673232711a82006d8c12"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.19/23step_0.4.19_darwin_amd64.tar.gz"
      sha256 "8b3d97b45258a620f73fd1882be297e26d731102242eba3cda5b5316b4f96edb"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.19/23step_0.4.19_linux_arm64.tar.gz"
      sha256 "ce572448362337a69b244ebccaa235a6da60d286ae38b3cc4953385371b33f71"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.19/23step_0.4.19_linux_amd64.tar.gz"
      sha256 "af47e8be174c2f7a4509bb1aa9fb6633c2aeb2d20b45e5f06af2e3d1e891d1a6"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
