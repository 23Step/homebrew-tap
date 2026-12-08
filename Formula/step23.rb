class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.13/23step_0.4.13_darwin_arm64.tar.gz"
      sha256 "f924102cf9c686a9cc50589d9cc2142e8d886441bc53b6c10b18012daa829210"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.13/23step_0.4.13_darwin_amd64.tar.gz"
      sha256 "f929e178176e4823d13e8f45cd58018f952b2be2d7acd1beeb3bd0fafcd6bae7"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.13/23step_0.4.13_linux_arm64.tar.gz"
      sha256 "14d1b52050b4634bb45a929cec44a03537982bdd7618a524a848dace8715d413"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.13/23step_0.4.13_linux_amd64.tar.gz"
      sha256 "16db7c9bd0ab5130b1c515784f712070b950788ce3e2865d7cc8476cc89a341d"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
