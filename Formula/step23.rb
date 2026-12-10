class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.18/23step_0.4.18_darwin_arm64.tar.gz"
      sha256 "a5824f6bea0dcf296ba8a14361fb11d500205b5961dd61e1a7d7d49856bf5fa2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.18/23step_0.4.18_darwin_amd64.tar.gz"
      sha256 "962c3ff0d3b7d8584d9f39e6fd66c8bfd008eb65c4799957f9416125eb2a7a0c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.18/23step_0.4.18_linux_arm64.tar.gz"
      sha256 "6266ddb23144340d414a0d900473f55c2e81dce0ec2081d135257886b91ffc8d"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.18/23step_0.4.18_linux_amd64.tar.gz"
      sha256 "b307f7d4104927eeda0a777218f391d385b7cb2b019e60d14039f80b97c279ce"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
