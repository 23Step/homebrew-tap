class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.24/23step_0.4.24_darwin_arm64.tar.gz"
      sha256 "0b085a1e9e214f906368d9812ca123ba8734159cf667e8a19df254c22124e9e9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.24/23step_0.4.24_darwin_amd64.tar.gz"
      sha256 "9a14cdb21854e157d836f8fb5a6ccb6f568b1330a209ca073d67bf7a1c237462"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.24/23step_0.4.24_linux_arm64.tar.gz"
      sha256 "cdd1d0076388ca9f3c5f788e15e4e2d0dac132039f0975b7cac642e96c9d2a63"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.24/23step_0.4.24_linux_amd64.tar.gz"
      sha256 "0e77b04942ee54720f87d6f980e4e811a917448197f8c1a5d4cf858dd6edd75c"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
