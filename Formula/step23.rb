class Step23 < Formula
  desc "Local replay server, capture daemon, and hooks for AI coding agents"
  homepage "https://open.23step.com"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/23Step/23step/releases/download/v0.4.0/23step_0.4.0_darwin_arm64.tar.gz"
      sha256 "adadf160f87ab0c4580de8eca53aa3943a27e51126aa65ac3af9a465a9791d4f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/23Step/23step/releases/download/v0.4.0/23step_0.4.0_darwin_amd64.tar.gz"
      sha256 "346ee77273b5d72e58d2c5c8ac4cd17ec6fa92d52af1228ac1c09daa40d98eb4"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.0/23step_0.4.0_linux_arm64.tar.gz"
      sha256 "61113bd36e312e481e79411ce5720fe8dd00212578f222de2fa7c8fbebcc7622"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/23Step/23step/releases/download/v0.4.0/23step_0.4.0_linux_amd64.tar.gz"
      sha256 "96b99a25e3636fdf01b0afcdf7e114ed30c10f7ca7e10c90739df674447b6ba7"
    end
  end

  def install
    bin.install "23step"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/23step --version")
  end
end
