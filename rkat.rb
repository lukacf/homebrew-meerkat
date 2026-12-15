class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.24"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.24/rkat-0.9.24-aarch64-apple-darwin.tar.gz"
    sha256 "584c139b2247c01c531636e5fc0b729c6cd2dedc490c73024b7a279a6cead5f3"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.24/rkat-rpc-0.9.24-aarch64-apple-darwin.tar.gz"
    sha256 "d15a86b2b9939045810cf7eb976f4df7ef3089691b4f48beb7c698a511b94f28"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.24/rkat-rest-0.9.24-aarch64-apple-darwin.tar.gz"
    sha256 "012e93f59b67265eb98de6d728ba4068f725510d8b2b28bc4d258776cc8f2402"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.24/rkat-mcp-0.9.24-aarch64-apple-darwin.tar.gz"
    sha256 "7011bf8c43be20dbde2ee5afbda5de146dde1defbe342a0e5d2e33ecb66a5bf4"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.24/rkat-0.9.24-x86_64-apple-darwin.tar.gz"
    sha256 "d6d4efdc0ddd5c1c722c6355d9c6d12ff8315df49c6adfaf7c7128c209e80861"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.24/rkat-rpc-0.9.24-x86_64-apple-darwin.tar.gz"
    sha256 "d37fe9138fe5011b4bc918154f125331da087fb67b6bc4f37d141d75bdc5b9ef"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.24/rkat-rest-0.9.24-x86_64-apple-darwin.tar.gz"
    sha256 "a7522c4fb1379b498e89ff80208f531e454080fa79c1d24b1fff63671cc52ca5"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.24/rkat-mcp-0.9.24-x86_64-apple-darwin.tar.gz"
    sha256 "052256111cf6348659422de0b54bc153dc1914c65858d793a3a312b05fe9dffe"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.24/rkat-0.9.24-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "078e408a23787a5cc39ce988de512c7a34bca175d7fadebc9778986f29f052c0"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.24/rkat-rpc-0.9.24-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "28b24f33a0930bb368f1fb546ebc4b65f31ae335d5d52efa7fd9992340d0d275"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.24/rkat-rest-0.9.24-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "f57642fcdd27b5ab908f53b7227d3f415e07bd0b695d2a6df20d2fea3f374795"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.24/rkat-mcp-0.9.24-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "85d4f5b035c434d73af02bcea7ebf5b1f9a90783a24848196624bb29bdbc2158"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.24/rkat-0.9.24-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "4f4b817aa465718e4b275eb78cc642bba3ae1ef1e2f6b86c3bac7e9a90210286"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.24/rkat-rpc-0.9.24-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "49d723d302c738d8f9501c3a10c13f5d1ecef248f8499ac96427de8c1a120b0f"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.24/rkat-rest-0.9.24-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "9c08ec86db32639d4bb4662986a784f68e156df21931d14b9ddb5534a1653d2a"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.24/rkat-mcp-0.9.24-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "8f33b1b3141a798504e6ea17e4846be9b913a5b32497e7326c0b3b880491a10d"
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
