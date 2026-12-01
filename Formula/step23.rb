class Step23 < Formula
  desc "CLI, browser/X11 capture daemon, and local MCP server for 23step"
  homepage "https://23step.com"
  version "0.2.0.20261201082841"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.23step.com/dist/releases/0.2.0.20261201082841/23step_0.2.0.20261201082841_darwin_arm64.tar.gz"
      sha256 "9119d72f63989c0d0206e8ff8c4096d90c83d54b8778165ea3c2713608bbd3de"
    end
    if Hardware::CPU.intel?
      url "https://api.23step.com/dist/releases/0.2.0.20261201082841/23step_0.2.0.20261201082841_darwin_amd64.tar.gz"
      sha256 "3e6d48046f81168aa2c206fcce3e3898646b948f41395d6c0f95cb8ac85b93e3"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://api.23step.com/dist/releases/0.2.0.20261201082841/23step_0.2.0.20261201082841_linux_arm64.tar.gz"
      sha256 "fa8a8f1a3306821f8e7659af2f57eb870ca0d2f334adb964184422b8706ce7fe"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://api.23step.com/dist/releases/0.2.0.20261201082841/23step_0.2.0.20261201082841_linux_amd64.tar.gz"
      sha256 "abb8c8843e84f2fe570ced7216814e5bb98774defd2bb6c40e35438991407091"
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
