class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.25"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.25/rkat-0.9.25-aarch64-apple-darwin.tar.gz"
    sha256 "9ef53a1e3dd8fca4a6e76a4b6e264502bc7b7f66b15ce68adfc76c8288f4aad0"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.25/rkat-rpc-0.9.25-aarch64-apple-darwin.tar.gz"
    sha256 "8cd563abb30cd8b0b7c5ddfa27817ba104a3d2e6b41bcd65a2ed71dc5105c127"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.25/rkat-rest-0.9.25-aarch64-apple-darwin.tar.gz"
    sha256 "25834dc69a0d8fdfba0e1e620c78735e93fc6d5365d8943ed0a99a8b264562e9"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.25/rkat-mcp-0.9.25-aarch64-apple-darwin.tar.gz"
    sha256 "42136d4d2ca7aa32966043cda4cb2a707dcf2072862c6e86ffd84244fcf86512"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.25/rkat-0.9.25-x86_64-apple-darwin.tar.gz"
    sha256 "a0055989b4aed5cf87ea6d6a27afcc453f9e958a81011ab3e0882fb5645516bf"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.25/rkat-rpc-0.9.25-x86_64-apple-darwin.tar.gz"
    sha256 "f3e83d5f4e69e34827bbe82d564ecb8170938aa48ee0ae06ab9d37c6b33a5b56"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.25/rkat-rest-0.9.25-x86_64-apple-darwin.tar.gz"
    sha256 "dcee2e0a0fce81f5482c6304d249d14bc6aeeda8db1884d856819b1b70f1eb2b"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.25/rkat-mcp-0.9.25-x86_64-apple-darwin.tar.gz"
    sha256 "16c3f23dc5d8791563222d13050a99dd4d887335042d0fbf018e73136f35763b"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.25/rkat-0.9.25-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "244693f8dcbdec867833175a1bcddbd2f7ecd4a13c843f3df8358adcc6b8a62e"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.25/rkat-rpc-0.9.25-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "d9df487f0f67380bdc681852549d944a90e266cacb7d84cb87627953ca403162"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.25/rkat-rest-0.9.25-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "221b38bf1d87df885b5f09f5fb9206914c2617e47be3a21c58c5b8dec0539edf"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.25/rkat-mcp-0.9.25-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "b563f41bc5f9cc197a3c43bd74308fce1411590679aed95ab7925aef53845e84"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.25/rkat-0.9.25-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "fb6f79e30679a4e8d3c1d4e5c5ac65bee93a5c116a21ddffc1f2cd75e289bead"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.25/rkat-rpc-0.9.25-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "2a41049a2f9c62c463519b6a752839f31091c3cab6d383e79a0b01102498fcb2"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.25/rkat-rest-0.9.25-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "72d132cc17aa53395bb923aaa1943ca99e97fc6ecbc7f9691bd18151bd52d60e"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.25/rkat-mcp-0.9.25-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "d07f8a85c4149917384cad050411044803dcb32e7d5fef2f0ee48487e148ca76"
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
