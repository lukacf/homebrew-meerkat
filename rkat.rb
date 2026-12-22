class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.30"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.30/rkat-0.9.30-aarch64-apple-darwin.tar.gz"
    sha256 "6e2536c53330b7d5ed15f840913526ffb0e7a36f56390cfd52a1bc62d779a2e7"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.30/rkat-rpc-0.9.30-aarch64-apple-darwin.tar.gz"
    sha256 "1a9f1d06b872083114597815005390d3ea06aac0490d284c4db2f31760a2e2aa"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.30/rkat-rest-0.9.30-aarch64-apple-darwin.tar.gz"
    sha256 "c24ca3ff19543a461cef61268bd321ab13add6a7aff3505f0b8dbc3787a23d11"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.30/rkat-mcp-0.9.30-aarch64-apple-darwin.tar.gz"
    sha256 "e25d31c8353fa6a8af0e21b322356ec8a154fa0f0b7668f2cca0aaf20019e1b6"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.30/rkat-0.9.30-x86_64-apple-darwin.tar.gz"
    sha256 "4169e9e4fd81946b8dad023afbd9ca42c5dc6d2c0447fbe69674735e0c94d18c"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.30/rkat-rpc-0.9.30-x86_64-apple-darwin.tar.gz"
    sha256 "b04317bf5f1d84717399b27cde5aeb7edd03b93fe82460933ad2416bb5dbaac7"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.30/rkat-rest-0.9.30-x86_64-apple-darwin.tar.gz"
    sha256 "792e6959d3924f3f16ea12e405d1997efb44a8ac3eae99b9fd5eb04efbf7c437"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.30/rkat-mcp-0.9.30-x86_64-apple-darwin.tar.gz"
    sha256 "610e0fd79467edb73d600338536992dcdfe775b67b6a1e3c8f30fbaaf081298f"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.30/rkat-0.9.30-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "54ffdb5d706976cf923e39a1b3081a722d80123213df1b93bc47710baca42216"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.30/rkat-rpc-0.9.30-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "df64a3d65dae334595414b271c5f73ba6259ed3d005ca4151add2e7769898394"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.30/rkat-rest-0.9.30-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "c9c5b88dc0e62a00ff09dd11026504ce2318ff9eca75eae3ec4b42545a3311dc"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.30/rkat-mcp-0.9.30-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "e4522d54338e516fe3b090207c65bc5467ed0fe3783ae6b66cdbcef2320a1fe1"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.30/rkat-0.9.30-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "9875a9a8cbf6fd724d190f341e1f69525a144847fa5e9ea572e4d19db8177639"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.30/rkat-rpc-0.9.30-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "00fb40ead17e52f54341af2658edb3e3984c1b00199a3f53ed4b9e6bf420c433"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.30/rkat-rest-0.9.30-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "1d0e56811be98b2746de9a67ab8a52476af7399e9c06e55afbb7f2ca25d60812"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.30/rkat-mcp-0.9.30-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "3c1edebcc7b5d44c64cc8e5340a4aeaf05765e11d679bd43027d2bd6259eed88"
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
