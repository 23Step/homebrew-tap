class Step23 < Formula
  desc "CLI and capture daemon for 23step AI coding agent workflows"
  homepage "https://23step.com"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step-client/releases/download/v0.2.0/23step_0.2.0_darwin_arm64.tar.gz"
      sha256 "fa52b64e7bc8ec9028f3dc11d23af066d654a48237a8bae2bb724a7d5cecefa0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step-client/releases/download/v0.2.0/23step_0.2.0_darwin_amd64.tar.gz"
      sha256 "a8ca34b1835e38f50317c2efa24153ede3b3d6d7eaccce60c6b9c31934dc9cc1"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step-client/releases/download/v0.2.0/23step_0.2.0_linux_arm64.tar.gz"
      sha256 "8f832ba136a1ff137665c750bd8b4c1f76c7587ef26253425c54f5591f9f86f8"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step-client/releases/download/v0.2.0/23step_0.2.0_linux_amd64.tar.gz"
      sha256 "99eeb1b4aed4746859ef2a81778afc449727c24e99e3462d52de4de583bd383d"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match "23step", shell_output("#{bin}/23step --version")
  end
end
