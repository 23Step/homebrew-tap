class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.5/23step_0.4.5_darwin_arm64.tar.gz"
      sha256 "e0a0cea712721ed99a3b70e356c13d905025222a3ce7808d3fd24cb1b08c3657"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.5/23step_0.4.5_darwin_amd64.tar.gz"
      sha256 "b07544c0686826fc8e98ea9cae426e044ea517927d4d382bd0ed4d89118fa0dd"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.5/23step_0.4.5_linux_arm64.tar.gz"
      sha256 "65fa5e29ca7d971f97924ff0cd3ca16d37c6fa1cc78f31451df2860aadb1671a"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.5/23step_0.4.5_linux_amd64.tar.gz"
      sha256 "32132610353ffd60dedba13d5f14bb49d2219bb85527d91a91fab2bf86aa53fc"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
