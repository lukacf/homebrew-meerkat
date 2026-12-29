class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.39"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.39/rkat-0.9.39-aarch64-apple-darwin.tar.gz"
    sha256 "12eeab3aab878af291f2afe9b0eecd8690544e2b5063f2f50cd629fab9869097"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.39/rkat-rpc-0.9.39-aarch64-apple-darwin.tar.gz"
    sha256 "4bf2936813db8840dacc456a321c03731b6fe8998e16ad07a71f6615091bd119"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.39/rkat-rest-0.9.39-aarch64-apple-darwin.tar.gz"
    sha256 "2629f2b263b2b072e1f6a53d6db826bd9b8c1d5b3e7157567e90b79933e51560"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.39/rkat-mcp-0.9.39-aarch64-apple-darwin.tar.gz"
    sha256 "aeca8f551348264f2bd147f2f61eb4d81acc297ac2d24c0d93d917351446c7f3"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.39/rkat-0.9.39-x86_64-apple-darwin.tar.gz"
    sha256 "7736a9520138df9e56e4fcca2bf120c1ce5429fc655237e9d7bfe0c82402eebd"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.39/rkat-rpc-0.9.39-x86_64-apple-darwin.tar.gz"
    sha256 "0528bb0b6239896b79538bd5541ea8e306111e9471b289dc584e3c2080417368"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.39/rkat-rest-0.9.39-x86_64-apple-darwin.tar.gz"
    sha256 "dd9a71a6afaef960f361ea8d5937ed87589ee953edec73d78d27d8d026dd2502"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.39/rkat-mcp-0.9.39-x86_64-apple-darwin.tar.gz"
    sha256 "5a2d875561589533db604b4bbe769f6be89033292786983296088b31f37ea41b"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.39/rkat-0.9.39-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "7a69b46e0f5dd9a9e28ab8435d2a959a43ff06a88d259a54822d05f54f68f847"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.39/rkat-rpc-0.9.39-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "ef8dbc9146e3e05ff830382e5b9507d405bc7d826c75662f2c03e647d956f17a"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.39/rkat-rest-0.9.39-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "73f2c91d3f5df49d88947f4e446656603fcdd1fea31fdb6fc8e0ab3d86792221"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.39/rkat-mcp-0.9.39-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "bd84fac7e4f84af1de39d367b927d90ef546d3558511ebeeb0bfef935b3fe826"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.39/rkat-0.9.39-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "343c1261dfcf859a6bbcfe54b4cc26bafa71308028aa61c51bf67904d4e37d05"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.39/rkat-rpc-0.9.39-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "630a4b10a5d494d0c654abcf1eab2016437528117ba3cccaadccc1d961d8c4a0"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.39/rkat-rest-0.9.39-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "542c4401984328027c237ee25330853f25eb3db4408b5374bb538f3e35f9c928"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.39/rkat-mcp-0.9.39-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "621a2bf86ea86649c4b4952013f3be36a9cc9687738209c5037f527998ec8487"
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
