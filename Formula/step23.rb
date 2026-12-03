class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.3.5/23step_0.3.5_darwin_arm64.tar.gz"
      sha256 "db7bd0ea032dfdf2c65f1a4110c1d407f958a053c8bf43b6c9122b0b12762cb0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.3.5/23step_0.3.5_darwin_amd64.tar.gz"
      sha256 "828eed5250e947888f59a0b506cfe038025a8592c6a8574bc0aee17ef0498c05"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.5/23step_0.3.5_linux_arm64.tar.gz"
      sha256 "d0a838acb95ec92b5b12ce70df67a0c3310ea7e105b6de717b9f91626fed3f50"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.5/23step_0.3.5_linux_amd64.tar.gz"
      sha256 "74a450a80898f8737129834a37446aeb1096e1f16782b47192ec4b09ba07ee34"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
