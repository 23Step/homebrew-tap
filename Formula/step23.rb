class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.11/23step_0.4.11_darwin_arm64.tar.gz"
      sha256 "cbc4734d090f4daf60547783a005bb3061e63371794231cf9343b4052341eeaa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.11/23step_0.4.11_darwin_amd64.tar.gz"
      sha256 "4df0aa549bb20a013abb920795a86cbb2798440899fdf790d68461491305575c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.11/23step_0.4.11_linux_arm64.tar.gz"
      sha256 "3952a1a9471c7935ea4d263c9b4e5107d8797ce538e97786280e9da0c83654f3"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.11/23step_0.4.11_linux_amd64.tar.gz"
      sha256 "5cda0cbfd407a1e426966fdb9fc8f7486aa95d74da29328758a2cd0959e25338"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
