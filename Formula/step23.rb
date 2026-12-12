class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.21/23step_0.4.21_darwin_arm64.tar.gz"
      sha256 "0a8e348cbd7e63b9b67f9f05774a51638912f57dab67e0b10bb42a0b981d1c11"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.21/23step_0.4.21_darwin_amd64.tar.gz"
      sha256 "1740d2bc04e7404f003f7648abdb6cb95d0f079a784a667a17b11f0422d04caf"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.21/23step_0.4.21_linux_arm64.tar.gz"
      sha256 "dd67719abe3d6eae644fea5af3c1ff87d9430eac29f25d82e60afe6f78e4a4a8"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.21/23step_0.4.21_linux_amd64.tar.gz"
      sha256 "90f02b687e72a92bee2bb1d88f6df00d235eba666137f8cc329d4d000205ec95"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
