class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.29"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.29/rkat-0.9.29-aarch64-apple-darwin.tar.gz"
    sha256 "77f1e2a8f086232bdf17fe66059cdbddc278d36b2296239898da33a3f608aa89"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.29/rkat-rpc-0.9.29-aarch64-apple-darwin.tar.gz"
    sha256 "d9a6cde93a2fc90623f362bd60bb8c9313d0044986a6c927f7e8ec10e4556aa1"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.29/rkat-rest-0.9.29-aarch64-apple-darwin.tar.gz"
    sha256 "2c4e37328c9c22425cc42a8c3ed7012b17869dde9a79c31341142c77e8fb2520"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.29/rkat-mcp-0.9.29-aarch64-apple-darwin.tar.gz"
    sha256 "cc8ae297e18777bc472b063d2c6e286001ec4bd076366c87f8b5f309a54e70d8"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.29/rkat-0.9.29-x86_64-apple-darwin.tar.gz"
    sha256 "4ce6e9bf7fb3d34f1dc4243a6df103f9850afb5d2c59288b6e326fcf843b5780"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.29/rkat-rpc-0.9.29-x86_64-apple-darwin.tar.gz"
    sha256 "f034d5e889749f205537391f4c88b6c3bc1a7a7632be92b9518b29c6b40f5f8b"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.29/rkat-rest-0.9.29-x86_64-apple-darwin.tar.gz"
    sha256 "5c299724ea2317527db844b53b326ed4997f9aa03f0cf9da6eeffd31b84dcf3f"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.29/rkat-mcp-0.9.29-x86_64-apple-darwin.tar.gz"
    sha256 "b0e0193695a177e27886bdedf0dafcbfb4f4ba4469879e8c3901b5124c533cf6"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.29/rkat-0.9.29-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "7c9aaaa38700c9381d2e1be33311989e9c6de09d84d8c1cc996f148c78777e43"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.29/rkat-rpc-0.9.29-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "03cfd15d97409de27862e518827668983468a38d058bab90067b17200d41b46c"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.29/rkat-rest-0.9.29-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "807366d2c8246dc7fb4a85b07a3be0b32691cede450c299f27013be2bd69dce7"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.29/rkat-mcp-0.9.29-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "1cc0c3edd57327a7e2ec8cf1d30fde778d9fc6f293901d20c854bff2669f6274"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.29/rkat-0.9.29-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "d872e88885ad0d10db6a2f6c5774a92ed33ee52bec6499aef6ea23e965e45797"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.29/rkat-rpc-0.9.29-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "bc2cf98c66f62e84bb7528e7995964a667a525bf906b527224fbf3c38fd72cf0"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.29/rkat-rest-0.9.29-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "e126d78bb1de8f14e6d0dc09a81ccf50ada7cb3b905d371364eb2be581513abb"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.29/rkat-mcp-0.9.29-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "f7f5eeb9f0a728ae1d6249343dcd395bebb89303126b42098052d3f054e5f886"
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
