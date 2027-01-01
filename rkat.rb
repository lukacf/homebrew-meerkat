class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.42"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.42/rkat-0.9.42-aarch64-apple-darwin.tar.gz"
    sha256 "3a7f458b533c001df9bcd9ac9ebf006ea88dd587917d493fc660684110a07abf"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.42/rkat-rpc-0.9.42-aarch64-apple-darwin.tar.gz"
    sha256 "32f36c6d2c059540632fcc99b34d77f6e062756b3224924ef1392e2dbd1c680b"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.42/rkat-rest-0.9.42-aarch64-apple-darwin.tar.gz"
    sha256 "a466ce162261756cd87d61b8f17a70edce9012c6b3ca00b8bb3cac28f09f07aa"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.42/rkat-mcp-0.9.42-aarch64-apple-darwin.tar.gz"
    sha256 "c12b3ef4fc087223d107db035e7f1cf5c88d874bec082c5451ec44af112aa3dc"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.42/rkat-0.9.42-x86_64-apple-darwin.tar.gz"
    sha256 "8259623c25deeef9237bd0b58bd9b9f087d6469561e5e07351b9a0f8cf1acf4e"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.42/rkat-rpc-0.9.42-x86_64-apple-darwin.tar.gz"
    sha256 "d01e8657666b8bf4a9ab17e9b6ec5493834b3409d39434bc9e646b0f767cf754"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.42/rkat-rest-0.9.42-x86_64-apple-darwin.tar.gz"
    sha256 "21c2ab98e5d0fd545bb7e3c1e10e370019f9e4aca17d9bd7d878e6aba9d254d7"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.42/rkat-mcp-0.9.42-x86_64-apple-darwin.tar.gz"
    sha256 "76641314362c118490429d8fa96ea35252aaf933d564fe234d96c9726158b2b4"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.42/rkat-0.9.42-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "4b002c5e1eae70a899df65329874ee8cf9ac77ddb2eeb8ab7135f7417a98a1bc"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.42/rkat-rpc-0.9.42-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "18bdb5723683a637cd52cd4e5cb71545c7f8440382cbe23452dc0bd743261414"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.42/rkat-rest-0.9.42-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "fd7627bb6796633d481df68aa538eaeeb88a4da97867f6be992dc7627deb6ce4"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.42/rkat-mcp-0.9.42-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "bcfb3084a140ece2bc0d41b533d2404556983c64db185c18231c3edffec9458b"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.42/rkat-0.9.42-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "168344c923dbc3b266c8d294aaa83cd9701c2b29dc67d0474ecbf0864a8cea55"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.42/rkat-rpc-0.9.42-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "1683ab7eee1fb611362bc90d32ced5c5bd5d2ca6c8bec5e16727de65674f824d"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.42/rkat-rest-0.9.42-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "0cf55b37e1f36d715096d9d17401b27301649e7561bed1e5314e89aee1f5ae53"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.42/rkat-mcp-0.9.42-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "29b8d9c42402ea37e9d4057ced83b92a14397befef791069630d9b3338ea29dd"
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
