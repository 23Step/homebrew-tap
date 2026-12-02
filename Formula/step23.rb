class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.3.1/23step_0.3.1_darwin_arm64.tar.gz"
      sha256 "4eae6ff0ed4f4da7c0309aaf3a07ca19613b660a7e0694b90530b4136436a80a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.3.1/23step_0.3.1_darwin_amd64.tar.gz"
      sha256 "fe555a19122948586effa850754790915083463cc839f93b5529426cbc24a1a1"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.1/23step_0.3.1_linux_arm64.tar.gz"
      sha256 "111cc057911969583ce455ba7be7b4fca323803afe8b3b3333be27883ee50655"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.1/23step_0.3.1_linux_amd64.tar.gz"
      sha256 "41380edd156bf714e4c1a67cf0095ddb8c6b6c6e4d2a4be97dbf8681a2044235"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
