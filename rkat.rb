class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.23"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.23/rkat-0.9.23-aarch64-apple-darwin.tar.gz"
    sha256 "b7219d1bff9eaa3befd3e5d43e362fd60b80a0dcb0afafa18633c83a954c624e"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.23/rkat-rpc-0.9.23-aarch64-apple-darwin.tar.gz"
    sha256 "2df58683bbee23f857f5e3f5056565f37f01f17bda85345aa26198c2b6f400f9"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.23/rkat-rest-0.9.23-aarch64-apple-darwin.tar.gz"
    sha256 "9c73ede00b189b798b895c0bf2184124ac0d98e4ccc28424a8905b1ce95e5dc5"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.23/rkat-mcp-0.9.23-aarch64-apple-darwin.tar.gz"
    sha256 "2b953b9b9e97d2ff5321d1b88d496b1c2adc35ccd12fa9239734219143343219"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.23/rkat-0.9.23-x86_64-apple-darwin.tar.gz"
    sha256 "88ef84d66da27aa8687da4bbe8a6e2f34cf09597e3814fb8922a1f0575a9edfe"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.23/rkat-rpc-0.9.23-x86_64-apple-darwin.tar.gz"
    sha256 "8c4a934fb50afc24f82946e16bf72b7cd0343456bfb9049e0cb5150f605d92de"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.23/rkat-rest-0.9.23-x86_64-apple-darwin.tar.gz"
    sha256 "d13bc8aa4ed73bf7de8e00a09150fc3d1687d77547c056ceaeb00258a70715ea"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.23/rkat-mcp-0.9.23-x86_64-apple-darwin.tar.gz"
    sha256 "db1d78d52c7dc27b96e922bc7fab1dc3c9ab24dc057262779c0c14704a7f03fd"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.23/rkat-0.9.23-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "cd4da8b462d05c8135fadd793cc91b03fa9b3daac9497cc5422fbd1f81c0316b"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.23/rkat-rpc-0.9.23-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "85b136b86fc3d0b6a799b62fa2cd9a612c38717d690a94c1d705d9eda7255eaa"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.23/rkat-rest-0.9.23-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "5100c72b932592ee9a1722788f1cd70b31549156f372ee17270adbd0e522d0d6"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.23/rkat-mcp-0.9.23-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "fd728ff44298c6cc2a2e395c1da31459388384dbc392048100c86dd4f27a0717"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.23/rkat-0.9.23-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7fbafcd7a3c8e02fefa173c7e644bef25cf535bbaba9393f15e21bfca6adc167"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.23/rkat-rpc-0.9.23-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "fb7e1c0199e02b6361f6bad350134a707ab2754b9975e1b322ad5ea06f82db51"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.23/rkat-rest-0.9.23-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "5a1e1895b2bfe3b9455de3bde8cb86988af1d836b2fc7a935cf1b78ab2ba2bb4"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.23/rkat-mcp-0.9.23-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "0bb380e95a92b7b8a986de730301f7c451d43cb1856f9961c308e4d7796110c9"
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
