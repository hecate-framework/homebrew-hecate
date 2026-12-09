class Hecate < Formula
  desc "Contract-first web API framework for Lua 5.5"
  homepage "https://github.com/hecate-framework/hecate"
  version "0.1.0rc3-0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc3-0/hecate-0.1.0rc3-0-darwin-aarch64.tar.gz"
      sha256 "ed6c5bb6ae15520125df829996ac33a54b72af1c109cdcbde2ff3ce14677c55a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc3-0/hecate-0.1.0rc3-0-linux-aarch64.tar.gz"
      sha256 "f6a6cd2c137fef9645c2ef817442621f52fdec39817d8428573e806a3b19d24b"
    end
    if Hardware::CPU.intel? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc3-0/hecate-0.1.0rc3-0-linux-x86_64.tar.gz"
      sha256 "28d0227d0a0dabf0493935f93862b420a61f3e7a241197c8045dd880f73cd589"
    end
  end

  def install
    bin.install "hecate"
  end

  test do
    assert_match "Hecate", shell_output("#{bin}/hecate version")
  end
end
