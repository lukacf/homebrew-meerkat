class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.40"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.40/rkat-0.9.40-aarch64-apple-darwin.tar.gz"
    sha256 "ef2eee5d4ab2ee2df82c78d5891fd45a392252f3925e321582385b9600b37847"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.40/rkat-rpc-0.9.40-aarch64-apple-darwin.tar.gz"
    sha256 "8d8bfbb4636f7b4de34b23519395273d835c0e081817bd0d088e5e5b9ce06fda"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.40/rkat-rest-0.9.40-aarch64-apple-darwin.tar.gz"
    sha256 "c5aed81a40b70ca80ae00704dccf92ae1348c1d36c85751259b3364a33bef913"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.40/rkat-mcp-0.9.40-aarch64-apple-darwin.tar.gz"
    sha256 "c2e3560988f2b6643f2879699062bbd15750e4fadb76834f3ffa6336880297fb"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.40/rkat-0.9.40-x86_64-apple-darwin.tar.gz"
    sha256 "74d6a8d025bdcd46b1006abe38144fbaffd1f84597546acc18bd75262ac016ff"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.40/rkat-rpc-0.9.40-x86_64-apple-darwin.tar.gz"
    sha256 "4d4e6b6ae2ebebb3891d42843955eb85cfb68e900cd9962c9e696d65ce587348"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.40/rkat-rest-0.9.40-x86_64-apple-darwin.tar.gz"
    sha256 "310ca509423e56dca2f93f373f4ec0620b2e4681bba21762b87ff3485285594e"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.40/rkat-mcp-0.9.40-x86_64-apple-darwin.tar.gz"
    sha256 "431ac9317946883f03df2f3953dcdb265405fe7b3a3905c4353f3e8bef84301f"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.40/rkat-0.9.40-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "6267c876919790faa163a7a4e6770d96deae962e617d9eb90d7e8dfad7330fb0"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.40/rkat-rpc-0.9.40-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "1c1f498050ee0be13164588e447669c7ac22e0d979cb74c9d1ee908feaf86abe"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.40/rkat-rest-0.9.40-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "5983590a80ba347b96676ae93c3e2d0e912ab419cce17ae48dcc397be0844b1c"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.40/rkat-mcp-0.9.40-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "558b7b75f28a5d6c605815427ce6ee11578b4f4fd17281f02662bbcd1006d3fc"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.40/rkat-0.9.40-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "489c47b4ac22c145460470888823b08ca0e52d9e4df2addcb9b22f4c7ed5ca27"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.40/rkat-rpc-0.9.40-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "bb050b14648aed00cdb702db0854749a36dd229a18fa03cfed835a649e092d20"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.40/rkat-rest-0.9.40-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "0f0e3453d9effd1597e8014ba12f8db3d5ff6d0f23521b497e890794ea9512d6"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.40/rkat-mcp-0.9.40-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "c9c92a3d7d5c6f65476d08e415d337ad0b9c3ffc7a95148d08b54b142dad6df8"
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
