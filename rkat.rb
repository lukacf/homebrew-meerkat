class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.27"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.27/rkat-0.9.27-aarch64-apple-darwin.tar.gz"
    sha256 "e2b5624fb7b97e60ffb1d4bdb30c67147e7326332641becc27eec81b6d070288"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.27/rkat-rpc-0.9.27-aarch64-apple-darwin.tar.gz"
    sha256 "61192602081364504e058daf79b7e734d04bd1e855290c292b15d05b174e2587"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.27/rkat-rest-0.9.27-aarch64-apple-darwin.tar.gz"
    sha256 "afd8b04545f62c44ef673a6e83df349ef98e2bc3f6f0ffe8a8c630c0f90dcf57"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.27/rkat-mcp-0.9.27-aarch64-apple-darwin.tar.gz"
    sha256 "256b8cee9e800c601e36dfc9ca25093b0b0310fd393f2769ffd148d9a5b85afd"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.27/rkat-0.9.27-x86_64-apple-darwin.tar.gz"
    sha256 "a394e6fe9230cc175acdc94ac80e60af5ee48d0016050153460b1dcc641f8ac8"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.27/rkat-rpc-0.9.27-x86_64-apple-darwin.tar.gz"
    sha256 "bdeaacd6a30db06e93203ce53d02e6c6d31bf44fadf1adcbc8a3d831ce51a61f"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.27/rkat-rest-0.9.27-x86_64-apple-darwin.tar.gz"
    sha256 "04b140226798d7e4c0ec534e12d3b58f0afecd4193d5f7be50e2fdd1f4483823"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.27/rkat-mcp-0.9.27-x86_64-apple-darwin.tar.gz"
    sha256 "a5cff512f76b52681d12b39c312c464872f28467ffbbca1c88f309573bbaa6b9"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.27/rkat-0.9.27-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "48be3acb3f7f157e606cfe71b4cb11b889372ed9976dfbf74b4d73033bc18c4e"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.27/rkat-rpc-0.9.27-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "82916c7fe60baffb52b14a8f63281239c4a85aec805527a4412957e30374be07"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.27/rkat-rest-0.9.27-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "85b534a75f35306eb9c2ad3f6151cd4ffa49f7f8356ee4b6e40772be3fb74c92"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.27/rkat-mcp-0.9.27-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "e6028c60a1cdf5570f5657f05a533762844bfbf863ca3a9fb729e2c592578aa9"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.27/rkat-0.9.27-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "cc8c174cf93fe1cf4ac897a2d850b33c56ed381d6e8a07e00cce99411fdf8db6"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.27/rkat-rpc-0.9.27-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "c1e4d5aa09e1176ebea68e5226228e7b46aad7464f4eb6a2db0a7604da23976e"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.27/rkat-rest-0.9.27-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "1b7f1b854b689adbef1dfa92916323a8906a1694f1020cddcd289b16ae55c5e6"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.27/rkat-mcp-0.9.27-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "2a8eea4f0e01260f6a51356b052c05825f872c22fc4a35aa4e792f796a50e9ea"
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
