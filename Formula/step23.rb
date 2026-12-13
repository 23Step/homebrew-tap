class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.23/23step_0.4.23_darwin_arm64.tar.gz"
      sha256 "17bfde3b42578f273ca7502919cc6738b8e75c7ebfe60bc4e1d9225defd1afd6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.23/23step_0.4.23_darwin_amd64.tar.gz"
      sha256 "d63b480b0e70d5fae85e933934813090b7a5f784e7520fb2e1676996dbe02375"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.23/23step_0.4.23_linux_arm64.tar.gz"
      sha256 "733eafccad4c0c1d07743054a687428fe248ca7a605873a0de61b647d5ddd3fe"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.23/23step_0.4.23_linux_amd64.tar.gz"
      sha256 "b42e6e244be36640784d459573d3d061a0b7b4594ed8abdd345b1aa0956da31c"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
