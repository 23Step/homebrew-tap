class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.25/23step_0.4.25_darwin_arm64.tar.gz"
      sha256 "adff14ff21e015fb3c264622b60754948f4fc0bdd91aa6bf757f1e529a6da133"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.25/23step_0.4.25_darwin_amd64.tar.gz"
      sha256 "37e80ac035dc92519639fc3f75f3c4f7900e4a942b2372e862cffd70a530e44b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.25/23step_0.4.25_linux_arm64.tar.gz"
      sha256 "2c6adbac16779c4bdb9a7e97cdacebc07a4eef3599626ff83c5c2f348c195fa4"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.25/23step_0.4.25_linux_amd64.tar.gz"
      sha256 "013ff5c0119254f5f39d6394ab8a49a04fab7a608695101c796b49760b8bfd1f"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
