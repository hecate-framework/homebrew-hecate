class Hecate < Formula
  desc "Contract-first web API framework for Lua 5.5"
  homepage "https://github.com/hecate-framework/hecate"
  version "0.1.0-1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0-1/hecate-0.1.0-1-darwin-aarch64.tar.gz"
      sha256 "2d3f9a1c36328833fbc35a46eac58d069991d299920a978e1f9e5f2946fb364a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0-1/hecate-0.1.0-1-linux-aarch64.tar.gz"
      sha256 "a070ceb02171157125590b18344af97e9c2fe61d6d76f3b13ebe89ee013f1771"
    end
    if Hardware::CPU.intel? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0-1/hecate-0.1.0-1-linux-x86_64.tar.gz"
      sha256 "9a19fce6b065fe7c6367ceddb0b872226d4be0906cfc2c702f7764fd37451d7c"
    end
  end

  def install
    bin.install "hecate"
  end

  test do
    assert_match "Hecate", shell_output("#{bin}/hecate version")
  end
end
