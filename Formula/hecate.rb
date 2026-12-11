class Hecate < Formula
  desc "Contract-first web API framework for Lua 5.5"
  homepage "https://github.com/hecate-framework/hecate"
  version "0.1.0rc5-0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc5-0/hecate-0.1.0rc5-0-darwin-aarch64.tar.gz"
      sha256 "eea26e98c3e8b5d75a7b5bddfb1ef908347d8e68af0849523f99f741c104a833"
    end
  end

  on_linux do
    if Hardware::CPU.arm? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc5-0/hecate-0.1.0rc5-0-linux-aarch64.tar.gz"
      sha256 "0644d3b87e9dff1324c575d930387076a46fc1b74988341cba3eb19c75d005be"
    end
    if Hardware::CPU.intel? do
      url "https://github.com/hecate-framework/hecate/releases/download/0.1.0rc5-0/hecate-0.1.0rc5-0-linux-x86_64.tar.gz"
      sha256 "c6fe11ae0ce42a78ca66b259be8e8267de9089464634da02402a6390a68335d3"
    end
  end

  def install
    bin.install "hecate"
  end

  test do
    assert_match "Hecate", shell_output("#{bin}/hecate version")
  end
end
