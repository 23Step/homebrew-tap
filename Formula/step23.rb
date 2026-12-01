class Step23 < Formula
  desc "CLI, browser/X11 capture daemon, and local MCP server for 23step"
  homepage "https://23step.com"
  version "0.2.0.20261201010854"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.23step.com/dist/releases/0.2.0.20261201010854/23step_0.2.0.20261201010854_darwin_arm64.tar.gz"
      sha256 "01bd8ceb8b7cf6129d6836360d40a49ab389551bfb329969f3f6c4db66b78db4"
    end
    if Hardware::CPU.intel?
      url "https://api.23step.com/dist/releases/0.2.0.20261201010854/23step_0.2.0.20261201010854_darwin_amd64.tar.gz"
      sha256 "49c5c3c6c5c597494dc1b98ed2009ed806cb23d57fef273afcc9abddd50b4107"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://api.23step.com/dist/releases/0.2.0.20261201010854/23step_0.2.0.20261201010854_linux_arm64.tar.gz"
      sha256 "7fd5769a0d3af9e4d137e24763bfd7d5c2cded24627e3f4b05182e5735c4690c"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://api.23step.com/dist/releases/0.2.0.20261201010854/23step_0.2.0.20261201010854_linux_amd64.tar.gz"
      sha256 "0a1a9239d3801b68353de45855fa3b22e75dfbb9d31b7d9f426937c72d4e419c"
    end
  end

  def install
    bin.install "23step"
    bin.install "23step-mcp" if File.exist?("23step-mcp")
  end

  test do
    assert_match "23step", shell_output("#{bin}/23step --version")
    assert_match "23step-mcp", shell_output("#{bin}/23step-mcp --version") if File.exist?("#{bin}/23step-mcp")
  end
end
