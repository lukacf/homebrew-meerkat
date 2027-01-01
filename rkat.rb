class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.43"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.43/rkat-0.9.43-aarch64-apple-darwin.tar.gz"
    sha256 "ade44288d8ecb15965c128effa378e92a72fd5c3b196f563bb6f79c0c67efd5f"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.43/rkat-rpc-0.9.43-aarch64-apple-darwin.tar.gz"
    sha256 "8d39047eee41acff4c56161059c118b2e57bfe8c0cf787e1584025f154e91757"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.43/rkat-rest-0.9.43-aarch64-apple-darwin.tar.gz"
    sha256 "8a9a8702a3b68f1cfc79163a4bb34d7676124076e710b562314f47e3601d7057"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.43/rkat-mcp-0.9.43-aarch64-apple-darwin.tar.gz"
    sha256 "3ec89f38e06d140c1e3d49dbfc9bf3f0a4ad7a4a617f12bb3f3af116a2d193dd"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.43/rkat-0.9.43-x86_64-apple-darwin.tar.gz"
    sha256 "b138b29807ef1eb4b982545aad6387a6b2fb8f450c2b7dd6bb04ae95cc6cec59"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.43/rkat-rpc-0.9.43-x86_64-apple-darwin.tar.gz"
    sha256 "e5060f6c9e005726c6509e65e785afefd16119e9e20f66f444f6d0c946b828e3"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.43/rkat-rest-0.9.43-x86_64-apple-darwin.tar.gz"
    sha256 "5a11e9eca7b458461d676f61182870f7cc34f28ee6f7f8a11975d86feb61eb1c"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.43/rkat-mcp-0.9.43-x86_64-apple-darwin.tar.gz"
    sha256 "29ec13cd01b7640e8826be2fdff1a654f8984ddf544f3f527ad2d13e28965baa"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.43/rkat-0.9.43-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "0287fd2f2d4bfd4ad1fca6bd949265d1b422a9d3ae6c173991df7e973dcd8598"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.43/rkat-rpc-0.9.43-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "9ac55e042a05a7ee4f11c15ad53949b96144dbc85f5031eac5ce753eef6ab255"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.43/rkat-rest-0.9.43-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "9d0183349e4f42e2a146059c763300d69569e6a96d08c1e34123cb52e118c162"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.43/rkat-mcp-0.9.43-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "570650b1959b2f9b100bc0cdd146a297c2c1a6555a4fc9b1e0ba64f1addf855c"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.43/rkat-0.9.43-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "36301a339c67c3e821768662d8b27caac3123a79bf7cddc5bf790136aeb9311b"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.43/rkat-rpc-0.9.43-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "4c8babba97dc13e79399cf17d73c593fe5a0a48fc6455902880fdf516eb89f7e"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.43/rkat-rest-0.9.43-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "123caf57deb1926056789c393b279f2dcb8c519b48237d04cae63809d411f62f"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.43/rkat-mcp-0.9.43-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "6cfaf79b1d94bc6e98e092c1fd3348d3a890199f35e24b601a2d208cbc2036b3"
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
