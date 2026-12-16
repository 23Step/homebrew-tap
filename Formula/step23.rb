class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.26/23step_0.4.26_darwin_arm64.tar.gz"
      sha256 "58e9144abe885c0ab219b710898670fd983857ef82f17c98df0ed360af908641"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.26/23step_0.4.26_darwin_amd64.tar.gz"
      sha256 "a71ba453d4bd8ec00fa76d039bc0c725cea0d0a83bc070dcc3f31825319a9411"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.26/23step_0.4.26_linux_arm64.tar.gz"
      sha256 "b04fb3a870353c7c07cf396a824948de259f8604d7e614ae677596dbd97c9f5a"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.26/23step_0.4.26_linux_amd64.tar.gz"
      sha256 "e75fb20835e36f566416595b01c891132d78fc508074433d1ed694a407e0436b"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
