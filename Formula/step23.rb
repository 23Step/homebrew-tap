class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.3.8/23step_0.3.8_darwin_arm64.tar.gz"
      sha256 "194f31c75461779542d6542d8d6bea3b4f25d82100da66ac44a50c25e1b4f531"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.3.8/23step_0.3.8_darwin_amd64.tar.gz"
      sha256 "af0d307a29b9a51dadc520bf505c14b93f72dc8ccaa74f10156416f5e25a0ab4"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.8/23step_0.3.8_linux_arm64.tar.gz"
      sha256 "d4aa20f139e449c71cf2b74a4705ed39536f6714ff691ff211dd398ed83d36f7"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.8/23step_0.3.8_linux_amd64.tar.gz"
      sha256 "0614044e866400be2a6d63056b7de1e19275bf2c853d9b7ebcd7bbe6dd5f1f45"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
