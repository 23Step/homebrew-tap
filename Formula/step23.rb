class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.3.0/23step_0.3.0_darwin_arm64.tar.gz"
      sha256 "db77e5ae621b8a6b6be37b29c881f3c5060704834cf9b6dd4544548240abc22e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.3.0/23step_0.3.0_darwin_amd64.tar.gz"
      sha256 "c1374824b7aa2a326ea9f499b26e50c5b556a49d85e35853b9848b0cb0a193d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.0/23step_0.3.0_linux_arm64.tar.gz"
      sha256 "0532ddc81dae6030881a96f55717960f5161bf0cab1955fd39581cdd543f4796"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.0/23step_0.3.0_linux_amd64.tar.gz"
      sha256 "8a73452785838f3fe31f2d84d284f6a20bbd976e5fa6ffc13d86efb5c37c6272"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
