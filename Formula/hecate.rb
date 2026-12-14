class Hecate < Formula
  desc "Contract-first web API framework for Lua 5.5"
  homepage "https://github.com/hecate-framework/hecate"
  version "0.1.0rc8-0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc8-0/hecate-0.1.0rc8-0-darwin-aarch64.tar.gz"
      sha256 "298b144888e15156dc059aef4da1b224efbecd9499713bbe76c2b70ce61efc9b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc8-0/hecate-0.1.0rc8-0-linux-aarch64.tar.gz"
      sha256 "cd4617deee1ff01159116d8f64fffd6827d66d51ba6e91ae9bb782c870e666fb"
    end
    if Hardware::CPU.intel? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc8-0/hecate-0.1.0rc8-0-linux-x86_64.tar.gz"
      sha256 "1e42d61de0e54714f15160d31d31e805712b505203a707c45799fc390397e8a9"
    end
  end

  def install
    bin.install "hecate"
  end

  test do
    assert_match "Hecate", shell_output("#{bin}/hecate version")
  end
end
