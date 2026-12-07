class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.10/23step_0.4.10_darwin_arm64.tar.gz"
      sha256 "62ae27101ed31820e52f0d71061399c6c70e705828350cf1915af2393e907760"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.10/23step_0.4.10_darwin_amd64.tar.gz"
      sha256 "69a0aacbb01551d208204839db6370d8dcac0c189101c518ad29455a5927656c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.10/23step_0.4.10_linux_arm64.tar.gz"
      sha256 "e1b03924c30fcf055fd6f42bf8c015f3f6f2d88cae5827a8d1111c92b8b26d06"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.10/23step_0.4.10_linux_amd64.tar.gz"
      sha256 "a6e56b9761a2f3b451e07f795f2cca25c74600f08fbb6dfb9710dbacb77874a6"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
