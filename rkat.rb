class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.22"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.22/rkat-0.9.22-aarch64-apple-darwin.tar.gz"
    sha256 "f12462f9bb658f9f55f4fa62eae08d81ff7c1528f7da0eb719c11286d499a517"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.22/rkat-rpc-0.9.22-aarch64-apple-darwin.tar.gz"
    sha256 "5cc5fa65b7ad92c2c58a258f9666613b270a0e8132cdb3318fa43d4002a46a53"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.22/rkat-rest-0.9.22-aarch64-apple-darwin.tar.gz"
    sha256 "b15a7aec1eae9ff737515d8f28444289830315a7d304484c1874a0796bdcdf2a"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.22/rkat-mcp-0.9.22-aarch64-apple-darwin.tar.gz"
    sha256 "955024b151bfa4bbcdd57ea6698d34de5cd7577a463612482b387dce2b6308a0"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.22/rkat-0.9.22-x86_64-apple-darwin.tar.gz"
    sha256 "294fddb4f133426bb16b4f53bbab3f451bdd9cfb9e74b97c3a8d9436e06dd4f2"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.22/rkat-rpc-0.9.22-x86_64-apple-darwin.tar.gz"
    sha256 "018437f7044d305568348e70594d40ba485af1df48cb881c21dfaf924bdcf80f"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.22/rkat-rest-0.9.22-x86_64-apple-darwin.tar.gz"
    sha256 "ca760b24e8b5100c13b9a3ce171e25096800872283aa1f539b768123650013f5"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.22/rkat-mcp-0.9.22-x86_64-apple-darwin.tar.gz"
    sha256 "5b924909a94c7866fc01df1762fa05ae160c5e353d3054b10ded035561b45a11"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.22/rkat-0.9.22-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "141d567c5422cd442cb17b47415d86778dcb85b49245cb342f463633cb951b11"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.22/rkat-rpc-0.9.22-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "59a8dbaf8a16f40a5b29e14470af5fe9c67d25a58b3be358b8b229076358c12e"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.22/rkat-rest-0.9.22-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "c263323a01fe69ca0625044fe65fb22cf69bbe6c394ed22d75d605012e1589ea"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.22/rkat-mcp-0.9.22-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "e67c52ba16cfe299379b6a577e000f685c7cb1ad4a9e7668ab6dfbff10b43807"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.22/rkat-0.9.22-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "16db386b5f1fc3c49a6bf150c305bc1aebb90edc0cd14db302147c658823284e"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.22/rkat-rpc-0.9.22-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "88c2fc04ad5f423cd3cb979b75ccde0fbafeb59c6bd4c7e86cf87e92cbb766c5"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.22/rkat-rest-0.9.22-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "5547947e0dbf80f4cb7fe5d750ccad4580da30d9d4faaf8fe586abd6732d417f"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.22/rkat-mcp-0.9.22-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "50cde79078d7fac3b7e32b1cfbe0d29f417cd9850447b7cca27859934befaea0"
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
