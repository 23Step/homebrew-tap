class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.3/23step_0.4.3_darwin_arm64.tar.gz"
      sha256 "3296ab9ed190f54fc204fb211a70f2e0998714bcce72d814c13948c1b63b0e1b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.3/23step_0.4.3_darwin_amd64.tar.gz"
      sha256 "bee44eda25467d9dc98225bb7955d1fa804385d96dd4460e1e374771b02a11ef"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.3/23step_0.4.3_linux_arm64.tar.gz"
      sha256 "3363c177024b098a3840c57ec1a6145f60544caa7f86949ae906d2626ef14e0b"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.3/23step_0.4.3_linux_amd64.tar.gz"
      sha256 "36b79b93c97806285cae1055fb61a8295c9cbaf3b5c25402795a1e19e5c7060a"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
