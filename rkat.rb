class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.21"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.21/rkat-0.9.21-aarch64-apple-darwin.tar.gz"
    sha256 "3b31d461d0e07b43c3ccc4e06ce206da07fe18d0abc95ff5906c2e20c63aeafd"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.21/rkat-rpc-0.9.21-aarch64-apple-darwin.tar.gz"
    sha256 "7a776b726f08e22e3eca0eb575ff443a95668815e579483852420e68f4eb40e5"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.21/rkat-rest-0.9.21-aarch64-apple-darwin.tar.gz"
    sha256 "9458b33309b19de04cb98e20e99bfa20fa4cf0af7f370c92907f3e871a6e2571"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.21/rkat-mcp-0.9.21-aarch64-apple-darwin.tar.gz"
    sha256 "401d40a84dd98a742ab372f8503288dd1255fecf410d4ed42b9201a65fafe2e0"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.21/rkat-0.9.21-x86_64-apple-darwin.tar.gz"
    sha256 "91f72513bc8981efaf2006d1f99135cdbc1c193633b3ef47a54ec5f0fe1f2bea"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.21/rkat-rpc-0.9.21-x86_64-apple-darwin.tar.gz"
    sha256 "14e8a75f7db24f8af84cddfaa627532e500e0c7f3fb00168dc4ae2ab7121e8d8"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.21/rkat-rest-0.9.21-x86_64-apple-darwin.tar.gz"
    sha256 "179e160423845c504222b847ad7885f13a2f918508ea3ceba4af7e6441889d1e"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.21/rkat-mcp-0.9.21-x86_64-apple-darwin.tar.gz"
    sha256 "572799dc8834007c88d47d4fe6ea9297937f915459b1df4da0f8ff41ebbd60ea"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.21/rkat-0.9.21-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "d38de2aa64eb08ed0a91172b20aae4dedc5f09b1be501f4629cff44bfdc50bce"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.21/rkat-rpc-0.9.21-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "6c992ea26910b9191065ac30bda14a65f74030b944e42b0ffd35d14b4b7ccb73"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.21/rkat-rest-0.9.21-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "15c198665c4e16f930507674eb10d716efc3d31df8bae67717baf1235e69e46a"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.21/rkat-mcp-0.9.21-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "68b7b0b4475b782d17bcc01e028118814027d4dbced2410df955b739dfd0cb41"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.21/rkat-0.9.21-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "59ac4d436fec364a4033c05cd958678e77311b24f709bba9af4791c3400c9298"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.21/rkat-rpc-0.9.21-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "99135ac687e06bc6c2636b6659ff22d8705419638db230eeceee827146df9f76"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.21/rkat-rest-0.9.21-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "5eb8bd5e3f8b5da25ccf1b538e12dda092d68ea5e5b88a0f0f2126ad2d0077e0"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.21/rkat-mcp-0.9.21-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "3b829629d47c01a288b0d1af432eea9b994ee95f25d4aebf5bcd766503016134"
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
