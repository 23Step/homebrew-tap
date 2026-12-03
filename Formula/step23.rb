class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.3.6/23step_0.3.6_darwin_arm64.tar.gz"
      sha256 "458659eea6a9027ce05ef475113e295fabaabede96fd11e6b71bd6ccb6f8190d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.3.6/23step_0.3.6_darwin_amd64.tar.gz"
      sha256 "36a8e65bd9c0347c6565211b97438115d283a4539b4c727bafcba447aa4e7146"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.6/23step_0.3.6_linux_arm64.tar.gz"
      sha256 "cada5fe75b5048baa17847227853e36bcdf59027f90a410b6fe80ec755b32317"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.6/23step_0.3.6_linux_amd64.tar.gz"
      sha256 "5bb2a1c69820831b5f53e348a165e2790b9e0cf7cc099f5cfe4c138fe70f9c7f"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
