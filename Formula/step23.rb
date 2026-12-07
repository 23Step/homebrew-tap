class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.12/23step_0.4.12_darwin_arm64.tar.gz"
      sha256 "27c5edfcf5cbdb4dae5877317f91b7325949c39a8ac2cef5f2743e24d8df2b11"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.12/23step_0.4.12_darwin_amd64.tar.gz"
      sha256 "b0ac91e0639a710d7ddd62dce77b00b3735187b70eff3064e2f2fbcd4de6f7ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.12/23step_0.4.12_linux_arm64.tar.gz"
      sha256 "3a707f967761d0d1633d25433987a2572f84fa07ed202ec9bae371919442208b"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.12/23step_0.4.12_linux_amd64.tar.gz"
      sha256 "e1760f5d8694f54ef6e961d507306ba2cb4f041b8db43c90c0295bdcfa1f72ff"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
