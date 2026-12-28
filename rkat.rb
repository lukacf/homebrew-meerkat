class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.37"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.37/rkat-0.9.37-aarch64-apple-darwin.tar.gz"
    sha256 "2e87d96a569396dbc4bdec51583b716db8b0268fa6cfc00082aeb6cfcb2fd8b9"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.37/rkat-rpc-0.9.37-aarch64-apple-darwin.tar.gz"
    sha256 "05519cb098def23a24c3b674f139cc19d4ee190406b3ef6b46cd531c5dcbf33c"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.37/rkat-rest-0.9.37-aarch64-apple-darwin.tar.gz"
    sha256 "4ec7655f3c2c8ecdadd69ee87a15e328f828042e2ec1007a719ad02b80ff7dff"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.37/rkat-mcp-0.9.37-aarch64-apple-darwin.tar.gz"
    sha256 "242b72388e3b35521b6048109916fd0f88b15361d7b51b050575da7db335fe58"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.37/rkat-0.9.37-x86_64-apple-darwin.tar.gz"
    sha256 "ca6259855cc352a7ee3501bca3c05ffccf5139ae5fae9895f3f5f77251a63e92"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.37/rkat-rpc-0.9.37-x86_64-apple-darwin.tar.gz"
    sha256 "626366c06b2b1c78235ac95b547ba00feb6b4c2edfecffe5add1679e0bbe9dcc"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.37/rkat-rest-0.9.37-x86_64-apple-darwin.tar.gz"
    sha256 "567700d5b1ea1ee33550bb3b4e12696bb8fdd5ed7eb0035a3d6b280f02d2dfde"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.37/rkat-mcp-0.9.37-x86_64-apple-darwin.tar.gz"
    sha256 "5a964a928ea132f2d7663c7379c92e4f013e2190956da777a4514fd9aa3c6a04"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.37/rkat-0.9.37-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "d531641c5b43bb0e6ba760036f3a5266b39a60a2ffdb173f657012c86f0d5965"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.37/rkat-rpc-0.9.37-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "c3ab376865b93a6b7be3128076423afea799a07703070a7ee9408c5bb6a524f7"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.37/rkat-rest-0.9.37-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "ea4be007534d567377dbceebba34f669141ddc2df246ebb4910480a03b62bdc6"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.37/rkat-mcp-0.9.37-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "df1c0f3b474dcc923076a4aa89f2e11c77bcd7eaf4d3bb020229c13b6f3d7ff6"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.37/rkat-0.9.37-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "d501a1bde5e9b084e17845d9833e1e40e49fd50637ac81d263f0175d5563dcc6"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.37/rkat-rpc-0.9.37-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "4fc56970d73846920b3a049a901f0cc1bd02d1815984e87848cca521e09e88f7"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.37/rkat-rest-0.9.37-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "6ac497412106db26a5e5873f8bb5777530d38b29901c074913e7b8173f3340ab"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.37/rkat-mcp-0.9.37-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "38e58595c38d7e07659451f806ce0081fb6cd9fe2452f86187c64dfa406a7076"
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
