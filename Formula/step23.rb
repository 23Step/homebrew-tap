class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.3.3/23step_0.3.3_darwin_arm64.tar.gz"
      sha256 "de3b750bb06f872be2de33fa089fb73783044f4cd33ac972af0828ba295dbe47"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.3.3/23step_0.3.3_darwin_amd64.tar.gz"
      sha256 "0197e6b928ed7a30a28f8deba6e159fc14219d37ecf36d4a613efa60cdafeebe"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.3/23step_0.3.3_linux_arm64.tar.gz"
      sha256 "30500dbf01b73b2217647a8dbb2c97db3755eceb3383db6146ad626f4f939afc"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.3/23step_0.3.3_linux_amd64.tar.gz"
      sha256 "a6701fb3256cbf810376591381b8c323da79acb9cd56831e751ae33112acbc23"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
