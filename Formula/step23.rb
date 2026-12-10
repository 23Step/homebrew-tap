class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.17/23step_0.4.17_darwin_arm64.tar.gz"
      sha256 "b5ba3752d259c24dcbf522654f6206b999a75e297306776e0d0b6e53aa5e6bb6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.17/23step_0.4.17_darwin_amd64.tar.gz"
      sha256 "ab4c45f17c308d199d06ec5abf3ed197ba6c852394d0fe16711e2dcffcf106b8"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.17/23step_0.4.17_linux_arm64.tar.gz"
      sha256 "9b7aa38bf54bab07c222593dc2b5f07dfd001d48ea9005d1cfbab575908286b8"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.17/23step_0.4.17_linux_amd64.tar.gz"
      sha256 "4d6f00309d212a1a731e15dd5a155598bfe5c3b8c08aef1c2273488d97b6f034"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
