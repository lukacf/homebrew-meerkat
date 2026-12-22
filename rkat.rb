class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.31"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.31/rkat-0.9.31-aarch64-apple-darwin.tar.gz"
    sha256 "6c759a8d348f04044916aff679623563ffe78284c3399e7119a675f5628e4e32"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.31/rkat-rpc-0.9.31-aarch64-apple-darwin.tar.gz"
    sha256 "99b824d230e042622720ca267bd563241fb00f1c48e4fb35e9830602aa7ea065"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.31/rkat-rest-0.9.31-aarch64-apple-darwin.tar.gz"
    sha256 "47cac96536f389facd0271e6fa5beae48695f7e56e82f978b8605a0c5f061f62"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.31/rkat-mcp-0.9.31-aarch64-apple-darwin.tar.gz"
    sha256 "a4e6dc09526890cf277cacff530f079e9b0de5270b3f6f9c72abee0e8553319f"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.31/rkat-0.9.31-x86_64-apple-darwin.tar.gz"
    sha256 "ee9ea9429671e970953ecc974f54804a5bd26cdd87bd7f98db40c39e6d404a31"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.31/rkat-rpc-0.9.31-x86_64-apple-darwin.tar.gz"
    sha256 "bd0d2ff2e1af6a656b6e1560f66fe800c0d3ef8fa84c7778b96a02a5aece88dd"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.31/rkat-rest-0.9.31-x86_64-apple-darwin.tar.gz"
    sha256 "4a91349010fa0cc01e086d9291f9432fd3aff044bd2cee48635b48def49a2db4"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.31/rkat-mcp-0.9.31-x86_64-apple-darwin.tar.gz"
    sha256 "12594ccffd9bba9f9d709661bc7fe0aba8079fbf50669d783b0b4fe08fff0494"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.31/rkat-0.9.31-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "7fe8728ade56b7f06e4004a3a0ac5f68d0ed9ff4f5735c6d7a7d0c52015e7c8d"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.31/rkat-rpc-0.9.31-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "d43a97598f3dc93560db6d6cb721e90daaf0866b838b0e3d74e987fe033998f8"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.31/rkat-rest-0.9.31-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "04f85798ca3ad6987f1e67b7016f0f56d3952045a39fff1f259e042792ad9bb6"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.31/rkat-mcp-0.9.31-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "a0935df96163a13f82e89b5d939328678cf4ad1d019541c094e2cafb64c5066a"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.31/rkat-0.9.31-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "a945f01dfe467c358609ba57c94810a27e90e72e2f6fcfc0121e11ffcb2f0f01"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.31/rkat-rpc-0.9.31-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "70385ce4b0289d339c893b40bbde9844912fd6c6096ebdcf363ef7d2e915f206"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.31/rkat-rest-0.9.31-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "580e16c0697d9bddd87c8e399dcf610dee657f08b32f06f88c15b9d326dfc154"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.31/rkat-mcp-0.9.31-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "3c9cf66a4d42fe8a91b776fb7a85580f321ddd1a4aeded139f85adc65d3895a7"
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
