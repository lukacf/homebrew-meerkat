class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.32"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.32/rkat-0.9.32-aarch64-apple-darwin.tar.gz"
    sha256 "e56ef2439e32f3c679ca01e0e6753db758b87167c0c6113eaf485789fc05ea48"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.32/rkat-rpc-0.9.32-aarch64-apple-darwin.tar.gz"
    sha256 "b69c9b39cee8bb271fed4ccbe207cf99976b1923c11b1acc9aaaeda0467ef7eb"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.32/rkat-rest-0.9.32-aarch64-apple-darwin.tar.gz"
    sha256 "650b10ccaac486bb64a19396201975441d8f3ba21cd221664ef085e79a706312"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.32/rkat-mcp-0.9.32-aarch64-apple-darwin.tar.gz"
    sha256 "fe46147c8cd7afbb4791f7b3fa96d361c55732592dad95093788deaab74b7a64"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.32/rkat-0.9.32-x86_64-apple-darwin.tar.gz"
    sha256 "fcacfcc94ceb8c05825c578f24ffbe3b080f1ab2ef5cc995226d5c5e7079b9f4"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.32/rkat-rpc-0.9.32-x86_64-apple-darwin.tar.gz"
    sha256 "1d40e7abd4fef053c13e662da0efd2405e4ccf802c8fd433cca58a427739a76a"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.32/rkat-rest-0.9.32-x86_64-apple-darwin.tar.gz"
    sha256 "9710f4e7bb6171f4833ac57322b0c3e6b2986d938bcdd952069a8962ca0c9909"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.32/rkat-mcp-0.9.32-x86_64-apple-darwin.tar.gz"
    sha256 "07f6e23ec367f231ddb67a41fa0d3804c9d3b2b2498d485df19f98806cb56727"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.32/rkat-0.9.32-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "2c2aedf6174f3d9faeb316e2664cc685d7cac6b2d3a6eb3fbb7568cb26cec030"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.32/rkat-rpc-0.9.32-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "a39ab2a7a783ad7b2552f5ac13813c005365b5249dbc506778f3c46940c7844d"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.32/rkat-rest-0.9.32-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "c6aacf16a00c1139372e682abda1f1555b0671807ec0eff446a6a04cab1803ba"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.32/rkat-mcp-0.9.32-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "4f071cb5a9818bc824c1fd6042bd176ba62201e37ee08478d57ea457e1504dd4"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.32/rkat-0.9.32-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "161e6404dbb05f46219413cdd8c66b252cb630f4f564022611b2f76ad93fa48c"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.32/rkat-rpc-0.9.32-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "98b719d1344dd8c8efef3fc8b32c835bc5d8f0cd3a6c78200809ca13c67862fb"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.32/rkat-rest-0.9.32-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "29ba5eaacc2389db7ad71c358ce28cab88f95e3f9fecf92a7b5c69fffcc042c3"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.32/rkat-mcp-0.9.32-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "29e0a369f550b8509b719bf78177fc2d77d37fee435bc2e7d04452c93b9137fb"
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
