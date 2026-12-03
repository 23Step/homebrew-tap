class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.3.7/23step_0.3.7_darwin_arm64.tar.gz"
      sha256 "1cf77e694c42890902f83f1e93094df3b66a0662ea7f65082c2d4ee66de661b4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.3.7/23step_0.3.7_darwin_amd64.tar.gz"
      sha256 "63b651c1e0a35f000920493744263b07f29bd0b59d593c455af24f149c5c8a61"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.7/23step_0.3.7_linux_arm64.tar.gz"
      sha256 "6880a6967fec5b652de330744c048a11617c215569cbdf747c04e4bc71a3a101"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.3.7/23step_0.3.7_linux_amd64.tar.gz"
      sha256 "a3d3fbccbbb4de14133cae6191fec15fd89abd4c76a9fd39716fa9711d036fbd"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
