class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.6/23step_0.4.6_darwin_arm64.tar.gz"
      sha256 "0c13bb99effedec7e0452bfd571f58844e1b38557a1d18ccfc396b950bdad8e3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.6/23step_0.4.6_darwin_amd64.tar.gz"
      sha256 "f66fc4519966290857b546815c5d33e54e819ac1fa6f10a117b65c8c055cff6d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.6/23step_0.4.6_linux_arm64.tar.gz"
      sha256 "7905f7ed15d87dfd9de0018492a7ba3a4ba2e6b06dab7207e1c2279a0f0363b1"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.6/23step_0.4.6_linux_amd64.tar.gz"
      sha256 "bdad3b86047a1e136f67018c16a3c3a6773128f47d109f45df8f14a4a55db874"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
