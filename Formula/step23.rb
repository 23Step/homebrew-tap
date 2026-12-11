class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.20/23step_0.4.20_darwin_arm64.tar.gz"
      sha256 "a3d4699db02f976e60ce1dd282aed11e871619a2ae7a46befd7c1c25506d6b16"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.20/23step_0.4.20_darwin_amd64.tar.gz"
      sha256 "d25c300245d5aca81ca052923712f3f181861dbefc42d8abed8ea5f200efe7f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.20/23step_0.4.20_linux_arm64.tar.gz"
      sha256 "5925509354a5cdd7ff62db9701e404573ab39b5be70960f1d5cad334d6034429"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.20/23step_0.4.20_linux_amd64.tar.gz"
      sha256 "3a4ab8694eecb5b56ed7dc2627ade139128fda61b2764dc7fe651c4ddbca7023"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
