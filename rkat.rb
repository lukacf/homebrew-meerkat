class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.35"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.35/rkat-0.9.35-aarch64-apple-darwin.tar.gz"
    sha256 "a0f0703913e545ac2d48bc2fb22652321be5fa91b86fc615f2778f66a7bda9de"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.35/rkat-rpc-0.9.35-aarch64-apple-darwin.tar.gz"
    sha256 "b990bd6695af082002fd0b9fa1fef0585da39b0fa5c15e638d6522c20300c61a"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.35/rkat-rest-0.9.35-aarch64-apple-darwin.tar.gz"
    sha256 "529051e9f0f4d125b909949ffa69461850ac561dc787ce8c4a21016e5d62bcbb"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.35/rkat-mcp-0.9.35-aarch64-apple-darwin.tar.gz"
    sha256 "ebf3f6ea92f7c39437998ed67d7e26a359b256f8ceefe13804416e04afd1c924"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.35/rkat-0.9.35-x86_64-apple-darwin.tar.gz"
    sha256 "e7836a00fbd1e0447ea67ac6082e294cf5a0e5fda5e7501cf9d6080e1e4e2ded"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.35/rkat-rpc-0.9.35-x86_64-apple-darwin.tar.gz"
    sha256 "9c9803a2e2dae4990fc988a7fbde06310ba0aa82398c6c5da280761aa17ea75f"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.35/rkat-rest-0.9.35-x86_64-apple-darwin.tar.gz"
    sha256 "9785427b3ef5a70113fd879dc4bb9eda2fc24ee22f6e08d1a1d6e326644c3e61"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.35/rkat-mcp-0.9.35-x86_64-apple-darwin.tar.gz"
    sha256 "a63d7f361cf7ee8d095347a265b8a2bce79444923161d790158eee09b8154266"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.35/rkat-0.9.35-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "5c97880c131a84aa7f74b9116ae41f1b41337e37a7d0dfa78d50470c4380689c"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.35/rkat-rpc-0.9.35-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "067c0dfeb6211aca996eaf1b8f1981826e1a0012384371555e3d015b42fa69ae"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.35/rkat-rest-0.9.35-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "a0fb18f0d352cc4d861d685ec33fd14854d5c634ce9a14bb826dff42848f130c"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.35/rkat-mcp-0.9.35-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "3d6fc82ad54c56e5903e916bb8c8c2a25da79625ac4e7738ba446b491fdba262"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.35/rkat-0.9.35-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ec978f5bb168f10a5e1e95d4aba0e9ea8f55ae26a14adc18f55103c8e20a3167"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.35/rkat-rpc-0.9.35-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "8f8787f4e6e2d6b344b2b4fad63eb04e25ecddb9cecbb9f721f8c3b5a11cfc0f"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.35/rkat-rest-0.9.35-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "71396c1dbc5317910655194904d8777a8731a07c83780bd08ee17e7e64062abf"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.35/rkat-mcp-0.9.35-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "258e36394da8137ebdfc70b1f8ff53c26e05a893bb7e624f8563421c1be8607f"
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
