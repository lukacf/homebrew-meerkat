class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.26"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.26/rkat-0.9.26-aarch64-apple-darwin.tar.gz"
    sha256 "3fd3bb590372b87c82ef8c81d45c8388226e1b0263be61dbaf0e08fcc4dcced5"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.26/rkat-rpc-0.9.26-aarch64-apple-darwin.tar.gz"
    sha256 "efa57ef8e108c45d6b56eb05acf97755014c183135fe1418d7d26836dd722bf9"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.26/rkat-rest-0.9.26-aarch64-apple-darwin.tar.gz"
    sha256 "3b53e71b46ebdf68678a8d4b2ee4935209bce5c7e1bff172b282980bf9ee4d3f"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.26/rkat-mcp-0.9.26-aarch64-apple-darwin.tar.gz"
    sha256 "e82258da49bff158d942bd010962c6280bd174f58c7c5b3b2d13668d640085e0"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.26/rkat-0.9.26-x86_64-apple-darwin.tar.gz"
    sha256 "32a72a3768087fc7d6066f25aec231e3571feb166413b69090de941ed9a1330a"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.26/rkat-rpc-0.9.26-x86_64-apple-darwin.tar.gz"
    sha256 "65650189eca2b1aad05e60bcb3becf961b02d1a910258b44f8623849a06b0ab0"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.26/rkat-rest-0.9.26-x86_64-apple-darwin.tar.gz"
    sha256 "4c2f3738cab990a1d29eca9cb1f30aeaae8dd8029bc4b1ffbfd54a063b50dcfa"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.26/rkat-mcp-0.9.26-x86_64-apple-darwin.tar.gz"
    sha256 "020e29b8881de17214d23769997542bda97f090230d72c4e21741867824a089e"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.26/rkat-0.9.26-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "92664df869fce574beffbf848bc987c0d64da078d228b20cc62cc4790d2abf84"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.26/rkat-rpc-0.9.26-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "403c99a9f097aa56d48385b000d2d664b81b7f05d898dbb7e93500ec862e576c"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.26/rkat-rest-0.9.26-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "56c7d4c52379956f3be994675d4f151a55481a02168fc6009d259552b81ce4d6"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.26/rkat-mcp-0.9.26-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "6af66761984b8c25e24df19de7b056d486b1b8a09304391a224d2278eb42a65f"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.26/rkat-0.9.26-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "59f1ae203fe9daae0c68dadbe1db6eaabfe40a34437b5e5413e58764e3055d3e"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.26/rkat-rpc-0.9.26-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "f33f0488baaab81c2f76459e5451aefb85200640fd2e18f270e0a9d01b87d571"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.26/rkat-rest-0.9.26-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "54fb493ce773eec04821f1e24f5013c9de454403462429ad273e22e3f4bdc32c"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.26/rkat-mcp-0.9.26-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "39ca73905750847002297c013c986e086f04168ad7133d9953f67c43bdbd9269"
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
