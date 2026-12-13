class Hecate < Formula
  desc "Contract-first web API framework for Lua 5.5"
  homepage "https://github.com/hecate-framework/hecate"
  version "0.1.0rc6-0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc6-0/hecate-0.1.0rc6-0-darwin-aarch64.tar.gz"
      sha256 "702564dbbab8ca0270232817e5216a005f4a3491b76670c1fe0059aee28e87b9"
    end
  end

  on_linux do
    if Hardware::CPU.arm? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc6-0/hecate-0.1.0rc6-0-linux-aarch64.tar.gz"
      sha256 "f39d29c6ec44c59be1f8e91a130a0527a081fc2dd1d975038fca6ee0bd7e3455"
    end
    if Hardware::CPU.intel? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc6-0/hecate-0.1.0rc6-0-linux-x86_64.tar.gz"
      sha256 "9bb8b8b4bbe796c3ef7f63c3006cf382f79b5c2386d5643c152d81383d771adc"
    end
  end

  def install
    bin.install "hecate"
  end

  test do
    assert_match "Hecate", shell_output("#{bin}/hecate version")
  end
end
