class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.20"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.20/rkat-0.9.20-aarch64-apple-darwin.tar.gz"
    sha256 "8a98603d2b53303f2a0163db1b686d968cf0e550ba5d1145d27e023e8cdcccf6"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.20/rkat-rpc-0.9.20-aarch64-apple-darwin.tar.gz"
    sha256 "90e4e469345d179d87e0b0566901d2c4df9fe264891a79efdccdabf24c073669"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.20/rkat-rest-0.9.20-aarch64-apple-darwin.tar.gz"
    sha256 "a7dd046934b3fa2676d5d14cdd1e7abaf04b8dc2369b4a41618a10c9e8d26d0b"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.20/rkat-mcp-0.9.20-aarch64-apple-darwin.tar.gz"
    sha256 "13ee16c1eae7a66f204bf72f2ca41fcd76fcb9296ff304bd4df6b7fa1f2b9446"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.20/rkat-0.9.20-x86_64-apple-darwin.tar.gz"
    sha256 "c6a0068476cbb212517d5461b2ca0d89d8305c512f6d783b23412b7a3713127e"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.20/rkat-rpc-0.9.20-x86_64-apple-darwin.tar.gz"
    sha256 "2bb69ece2d37dc251f660461f31f4d906c525d77cd606b7e087530d1e19b0f1d"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.20/rkat-rest-0.9.20-x86_64-apple-darwin.tar.gz"
    sha256 "def771ff127692add4b33862820db49a92028cabdc7f784614d85ee582a30825"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.20/rkat-mcp-0.9.20-x86_64-apple-darwin.tar.gz"
    sha256 "f8eb249c272c6f01991b980b5b49d04894ddd9dbde332727ce29cd64de87d9e5"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.20/rkat-0.9.20-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "fa49f9cb5dcd5b624cfee26f09a82e7136e14541a4e85928bf342e541a9ae51c"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.20/rkat-rpc-0.9.20-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "9b45c115775acf675234193875c22dc9d83533e1ef27b829120cde7425f16ff9"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.20/rkat-rest-0.9.20-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "b65c03471acd91d4b30ff24245fd1afb831f05dbd8109a32ed16c2f177cd8bbc"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.20/rkat-mcp-0.9.20-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "1a7489750b4d7690539bb0a76161c7a15fd881f0b0fb448e65e10c11d4e46334"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.20/rkat-0.9.20-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "f7e3e3a11f21a525ee62b161391a614647468fe35ec23e8723c090f614554db4"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.20/rkat-rpc-0.9.20-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "e7cf46b21dcbbe653472463aa9af24118ac5f61e29140d4132c2ea0f0827ca46"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.20/rkat-rest-0.9.20-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "c8516caec9587f529f2212e8312c6c949af02b62847d9fe9142f4826cd0684da"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.20/rkat-mcp-0.9.20-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7be3b7ae4c329098ef0a3bd44aabbef5e21897fd815722b2c8abed9c9e375697"
  end

    end
  end

  def install
    bin.install "rkat"

    %w[rkat-rpc rkat-rest rkat-mcp].each do |name|
      resource(name).stage do
        bin.install name
      end
    end
  end

  test do
    assert_match "rkat #{version}", shell_output("#{bin}/rkat --version")
  end
end
