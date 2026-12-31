class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.41"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.41/rkat-0.9.41-aarch64-apple-darwin.tar.gz"
    sha256 "769ef7cc9d5b9f413764de3290bbe0e9a774c68737dc6e4e63f0315bc3c7250f"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.41/rkat-rpc-0.9.41-aarch64-apple-darwin.tar.gz"
    sha256 "11d6da24fc91ece94f57d07ae779d8561c51ea347b767c6824d9f53f7dc54e74"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.41/rkat-rest-0.9.41-aarch64-apple-darwin.tar.gz"
    sha256 "d7f9ae58a1ce23b45a1396475d156ba1541bb775c775b0d8c77f0912dea9f9a2"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.41/rkat-mcp-0.9.41-aarch64-apple-darwin.tar.gz"
    sha256 "08c5755049b034a0d1ad62b638068c38acebe2e543ebf9b0fe56b70fe3e15ee7"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.41/rkat-0.9.41-x86_64-apple-darwin.tar.gz"
    sha256 "75d15ca1d04f04467d5f928f7cced63601cbeae780753134e28fe80cab1d5cab"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.41/rkat-rpc-0.9.41-x86_64-apple-darwin.tar.gz"
    sha256 "66567cff574ac488ded08d80390d9611b9580e635572710f409f369afe21ffc2"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.41/rkat-rest-0.9.41-x86_64-apple-darwin.tar.gz"
    sha256 "6a33c40cc9b7654fd414f3aa1bc5fd5b2fa516a90d6f6a81f5405dcc60da227e"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.41/rkat-mcp-0.9.41-x86_64-apple-darwin.tar.gz"
    sha256 "72c4ce5ff7e4cc2dc8eb7140cd2c0efc4d102574800ca11830116ddb05622c26"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.41/rkat-0.9.41-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "d73738485db1ef7b268e0b1c4401528aeecb1697f44f81dfe5798422064e1adf"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.41/rkat-rpc-0.9.41-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "a75c8a040698dc3d5cc645b3c2ebdb888fb9cb69ba7af5320a24572d2100ed1e"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.41/rkat-rest-0.9.41-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "bbf724fc811200e61039748a111c61b676b0fe47d132d3409b3f0aa859f5eb32"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.41/rkat-mcp-0.9.41-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "dd9aa7a8c6cf924d6b67fcb34398a2b6d22ec002fa30c41c57c131fd87c3d33e"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.41/rkat-0.9.41-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "a65ebfca0b218738beb1a075204b499d79115f43d3cf55c6c0ebcbd9bf101bac"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.41/rkat-rpc-0.9.41-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "46909ca6c3f0ccb155b9b77026d48e6c71873821dbee8fbbdbd049d34d970de5"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.41/rkat-rest-0.9.41-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "410992f41d1c8d306284300bdb93a0d4d839aead7c3ef66b1a3b3c61c30e85ae"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.41/rkat-mcp-0.9.41-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "c3089818cdab55617ef0423697fedea83d18f00dbfd43d54fe0293f56286b42c"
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
