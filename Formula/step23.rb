class Step23 < Formula
  desc "CLI, browser/X11 capture daemon, and local MCP server for 23step"
  homepage "https://23step.com"
  version "0.2.0.20261201044929"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.23step.com/dist/releases/0.2.0.20261201044929/23step_0.2.0.20261201044929_darwin_arm64.tar.gz"
      sha256 "9d86b1cd1b556c79da68d2d685183b26e6f0c7ecc831a8f1f59dccfc0b3bea16"
    end
    if Hardware::CPU.intel?
      url "https://api.23step.com/dist/releases/0.2.0.20261201044929/23step_0.2.0.20261201044929_darwin_amd64.tar.gz"
      sha256 "47cea1fe14dca69d16c3d974baea7ce9a66d5c401709eb77f5d1be1ce2a3302a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://api.23step.com/dist/releases/0.2.0.20261201044929/23step_0.2.0.20261201044929_linux_arm64.tar.gz"
      sha256 "4aa1c6b9fc5e89ad250ffbd62924b69f47fe37983f47d516b2b753e1ec2581b8"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://api.23step.com/dist/releases/0.2.0.20261201044929/23step_0.2.0.20261201044929_linux_amd64.tar.gz"
      sha256 "5c069ea10f2651b9351da497b606e073428d81677a1696b2307558121ba09fbc"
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
