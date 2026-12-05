class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.2/23step_0.4.2_darwin_arm64.tar.gz"
      sha256 "d040b75b6ced4c8403e591a23f8a9c9fefe49ccbd706bd74926f174ba0e84251"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.2/23step_0.4.2_darwin_amd64.tar.gz"
      sha256 "070e52384a701c165cea870e65b2a3b6fdd57b058bc1d83bb1296693a787ed47"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.2/23step_0.4.2_linux_arm64.tar.gz"
      sha256 "6c60ce1dba8bce1a419b951b4b3208c4bf277ccaf213526f2bf568b8ee0cdb1b"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.2/23step_0.4.2_linux_amd64.tar.gz"
      sha256 "7525f563f4e2b0c2b1ad011ba18aea455492866fba17ace8f079bd377234daf1"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
