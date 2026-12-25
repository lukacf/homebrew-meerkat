class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.33"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.33/rkat-0.9.33-aarch64-apple-darwin.tar.gz"
    sha256 "02df089de4a6c8ffb0fe25a3a0f9fa95b49491603395028d440c91bb526a2c33"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.33/rkat-rpc-0.9.33-aarch64-apple-darwin.tar.gz"
    sha256 "06ff94f675f72a49084bc5be238a599e0532d2c73cfa20701094fc6dd83862bf"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.33/rkat-rest-0.9.33-aarch64-apple-darwin.tar.gz"
    sha256 "7db6aa1e5f27055873bddee21ab89ecbe45de1bed763fe42d49dfce4f3edde30"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.33/rkat-mcp-0.9.33-aarch64-apple-darwin.tar.gz"
    sha256 "caed5417ae8094d4bded9ccf29e88446bea4badcb759becbf69d0555d57a2142"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.33/rkat-0.9.33-x86_64-apple-darwin.tar.gz"
    sha256 "70d063b51c528e2b7f4a162930c981fd66a12cade54ceacc629030ed9a9ffeb8"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.33/rkat-rpc-0.9.33-x86_64-apple-darwin.tar.gz"
    sha256 "e424db40873f427c82a381762bb58e2befc26e6cf104be7d7da99b5abdbf9dcb"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.33/rkat-rest-0.9.33-x86_64-apple-darwin.tar.gz"
    sha256 "597653b04322794c14cc54167b981b2ca37d6f11dca7d69fc2b362ec6871b0fd"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.33/rkat-mcp-0.9.33-x86_64-apple-darwin.tar.gz"
    sha256 "68e18cdd1b2ffa1eb88e10b5a9f33194c3834fa063ce491a5ce6fe65aaf7831f"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.33/rkat-0.9.33-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "f165b559d394d0fd34a6060c2c7575f8983d6805ffc6b9862e68cef91f532f5d"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.33/rkat-rpc-0.9.33-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "f6e28eb486bbd08debcce578007576a92e42e2fc10c9309c86b8d15efe19bed0"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.33/rkat-rest-0.9.33-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "b6828c54b76a74e10be0749f2aa962c65a433c2aaabdccaa71562bce0031adef"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.33/rkat-mcp-0.9.33-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "020b45d51fd35138207f710e3a5f91149fe00db4c6fbc2306761e2f6bbef99a6"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.33/rkat-0.9.33-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "3d9c03ec1eb547129861ab06bebab6dadcea4e50a7a4677fb0376d85c76db8f4"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.33/rkat-rpc-0.9.33-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ca633733f70011882c77f00db0ad25b265061c4705d5930ec8a0ee518a6d6a99"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.33/rkat-rest-0.9.33-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "032abb74f85f51efbd294ecfafdb56ae36cf633a2e6a8889e411c1515a768b78"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.33/rkat-mcp-0.9.33-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7f34d9607fcc83da0d626f527c7076e5765fc51323e6f1643311f283b3d860b8"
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
