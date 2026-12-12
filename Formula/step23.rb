class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.22/23step_0.4.22_darwin_arm64.tar.gz"
      sha256 "b6fd890a064f5bd647fba7c4edb4d8d406988379422d086fa64d7b26b30489c2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.22/23step_0.4.22_darwin_amd64.tar.gz"
      sha256 "926e7b98782f262108a381438a80c9fa54ccef5d0d6f6886192a85f9b0aa0376"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.22/23step_0.4.22_linux_arm64.tar.gz"
      sha256 "3b3924e9e890c2fdc9fb0444e2b132715c9b265144cee929583c0730a5154a73"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.22/23step_0.4.22_linux_amd64.tar.gz"
      sha256 "d365e6d8feed294bcdcd0a325e03dfd49f999c1362bf29c38b5fef03f2693c6c"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
