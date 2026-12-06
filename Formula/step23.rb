class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.4/23step_0.4.4_darwin_arm64.tar.gz"
      sha256 "00c6dcd2089d47e68cc299e0e8c48942c105f95457f93c6efbf41a597e702f10"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.4/23step_0.4.4_darwin_amd64.tar.gz"
      sha256 "cd3b4b8b60bb732e2a31c0afec252bc7ffffa20f87d54c803d2b5a2f781cf811"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.4/23step_0.4.4_linux_arm64.tar.gz"
      sha256 "2f35fbb8c62df307c8ff2fb771758252dba743ee275bfe9c85959ca7e24d0bb7"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.4/23step_0.4.4_linux_amd64.tar.gz"
      sha256 "6c3c872c26996dfcb9b8ae11910e0ccff32f46e1cb6cd407a5ce49f8eab5378b"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
