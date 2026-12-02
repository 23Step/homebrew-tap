class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.3.2/23step_0.3.2_darwin_arm64.tar.gz"
      sha256 "568245818f816c4b84ed004a83db78f69240aa1a6e26183681b73191ea366459"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.3.2/23step_0.3.2_darwin_amd64.tar.gz"
      sha256 "2c6ac32482b4645d4be025233a44027bcdbd75e0b5361f8bebaa8250ea0fce9d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.2/23step_0.3.2_linux_arm64.tar.gz"
      sha256 "405c0f6a4685edb729e49a89f4495995fb0a13082d5baad7150950fbee42d3dc"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.2/23step_0.3.2_linux_amd64.tar.gz"
      sha256 "a131a0630550b2643870f8b2daca48392051fd56ae0abf619cc3828396cb6a10"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
