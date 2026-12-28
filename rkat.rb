class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.36"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.36/rkat-0.9.36-aarch64-apple-darwin.tar.gz"
    sha256 "447b8dce29d299a376fd551b9ef71a292b825d1d4b158a3ccaf7eb4723d15d9a"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.36/rkat-rpc-0.9.36-aarch64-apple-darwin.tar.gz"
    sha256 "838b1a85fb9c2d398b93d5ed2747d7fdb3067e797abecc52c4e3900a68073ecc"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.36/rkat-rest-0.9.36-aarch64-apple-darwin.tar.gz"
    sha256 "e40dfd47f1d3ddfcebc9b24e8104dd9bec1ef66f6d73ac0268a4cb18bfb24552"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.36/rkat-mcp-0.9.36-aarch64-apple-darwin.tar.gz"
    sha256 "fc3ff45e1e850ef20cb1a92cf8f110c4b683e4488146e8413522d6598ab75942"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.36/rkat-0.9.36-x86_64-apple-darwin.tar.gz"
    sha256 "88671b6fcf4e53d5348c1160f276ccae4e40ab64c82c96a574d66240b85fd7ed"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.36/rkat-rpc-0.9.36-x86_64-apple-darwin.tar.gz"
    sha256 "c8aeb676d6c2278d42065de6f083eda1506e819421f2655327b0827a813d370d"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.36/rkat-rest-0.9.36-x86_64-apple-darwin.tar.gz"
    sha256 "2d6e644bec20e62107b222f1ef62f3329942dc060051236dfc454dde1ae376d2"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.36/rkat-mcp-0.9.36-x86_64-apple-darwin.tar.gz"
    sha256 "254ba8d02eab6e334d8c650386973047b901a89245a8195c77eae72f09b21859"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.36/rkat-0.9.36-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "e16c84b3ee8e9f6fb2c97ffd5ff04ad2c1baf175e8e8d5e4892fc9b5a506a945"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.36/rkat-rpc-0.9.36-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "a71ba03f44ac5a7fbf2b2f59ee76b56bfd54a532acd13dbf828f7c47c8b98dd0"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.36/rkat-rest-0.9.36-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "54b27e3ce029c8cf2e19b225d4381038fd1ffe8c2ec8cc2a56402afae85e7f46"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.36/rkat-mcp-0.9.36-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "78b5e41746ef4fd29db4e2f905059d0b2fad9b10b0110c1959a10b01aeec2e81"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.36/rkat-0.9.36-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "f05d0ec65853e4bde8ee87c961350bf3332fffab9351ecb1c6a73f8bb77329d3"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.36/rkat-rpc-0.9.36-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "14dd5b85e717dd362705d811b6fad030d9851e702264db7b1f81df7dbe1b5797"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.36/rkat-rest-0.9.36-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "79e6cdd0b49b9b64974493b01ca020cd18dd201ce1e430c9f4c6102609a27bf2"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.36/rkat-mcp-0.9.36-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "297e512a043e3fbb64182c36e0a6eb1ebac6340eadeb60249155b31627ce1610"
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
