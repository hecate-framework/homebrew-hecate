class Hecate < Formula
  desc "Contract-first web API framework for Lua 5.5"
  homepage "https://github.com/hecate-framework/hecate"
  version "0.1.0rc4-0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc4-0/hecate-0.1.0rc4-0-darwin-aarch64.tar.gz"
      sha256 "e9324694f52343cae6ef7baa2dfcc400f8b9aed70d9a9016224b5e3d9ef289d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc4-0/hecate-0.1.0rc4-0-linux-aarch64.tar.gz"
      sha256 "bfcde5d79a9c7da4602ad5e7ce14ae2d14325a6c45aecfe7ef3202f64f8aecbe"
    end
    if Hardware::CPU.intel? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc4-0/hecate-0.1.0rc4-0-linux-x86_64.tar.gz"
      sha256 "5ff33b9542c9d497bcc27b52120a7ee961f2bf426e95fb7ee1e62544ceead513"
    end
  end

  def install
    bin.install "hecate"
  end

  test do
    assert_match "Hecate", shell_output("#{bin}/hecate version")
  end
end
