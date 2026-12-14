class Hecate < Formula
  desc "Contract-first web API framework for Lua 5.5"
  homepage "https://github.com/hecate-framework/hecate"
  version "0.1.0rc7-0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc7-0/hecate-0.1.0rc7-0-darwin-aarch64.tar.gz"
      sha256 "95b4a689471cf487b82a217ad6678f9b1b58484c1505b07fbb01d9a1c0447e13"
    end
  end

  on_linux do
    if Hardware::CPU.arm? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc7-0/hecate-0.1.0rc7-0-linux-aarch64.tar.gz"
      sha256 "2df2b1d2ae1c9af9e4cc60becb49975813f35d6a73d6981c1d69e3dc959ad698"
    end
    if Hardware::CPU.intel? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc7-0/hecate-0.1.0rc7-0-linux-x86_64.tar.gz"
      sha256 "22279c173fe28af8baeed0f52b1533d64fecb97b54462be2b468f901e3063e52"
    end
  end

  def install
    bin.install "hecate"
  end

  test do
    assert_match "Hecate", shell_output("#{bin}/hecate version")
  end
end
