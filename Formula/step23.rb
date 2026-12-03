class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.3.4/23step_0.3.4_darwin_arm64.tar.gz"
      sha256 "ec0a2e4ef04757720942c5be6f76863d367067a60eb6731c5084bd95fb0e7322"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.3.4/23step_0.3.4_darwin_amd64.tar.gz"
      sha256 "92d42a2877ebec57c7811402d98579e486027092aa17f2d75e05af35d426459f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.4/23step_0.3.4_linux_arm64.tar.gz"
      sha256 "9f5501c110ccdac63622ed0ff77cf6d239d63489113f52430992474b7f2affbc"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.4/23step_0.3.4_linux_amd64.tar.gz"
      sha256 "8101c817f33b511f046abb7d2fc2721af8a1b861525369ca7a93c8bed4640e95"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
