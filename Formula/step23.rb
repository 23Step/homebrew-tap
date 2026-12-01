class Step23 < Formula
  desc "CLI, browser/X11 capture daemon, and local MCP server for 23step"
  homepage "https://23step.com"
  version "0.2.0.20261201193950"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.23step.com/dist/releases/0.2.0.20261201193950/23step_0.2.0.20261201193950_darwin_arm64.tar.gz"
      sha256 "d06199028fda9fbbc42377e647f69de251d7bdf8f5890e242dd9ba7a55c18412"
    end
    if Hardware::CPU.intel?
      url "https://api.23step.com/dist/releases/0.2.0.20261201193950/23step_0.2.0.20261201193950_darwin_amd64.tar.gz"
      sha256 "25cdef2043d97c7ee1202e12d59ea1d48983f0976aab686b979f8822514b9e8c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://api.23step.com/dist/releases/0.2.0.20261201193950/23step_0.2.0.20261201193950_linux_arm64.tar.gz"
      sha256 "cded44b3df994c6257b2a8cbe8023d5e000b8c493f269b3435c0c33bc264277d"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://api.23step.com/dist/releases/0.2.0.20261201193950/23step_0.2.0.20261201193950_linux_amd64.tar.gz"
      sha256 "bc39796c92ef2249c7233d95801d988bbac6b62545d52af7d0c255f057270da9"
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
