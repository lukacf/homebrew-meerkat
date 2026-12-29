class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.38"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.38/rkat-0.9.38-aarch64-apple-darwin.tar.gz"
    sha256 "81474a54ebaebf3939558db7118175ce86af10ac1299ce78a001553cb17763e6"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.38/rkat-rpc-0.9.38-aarch64-apple-darwin.tar.gz"
    sha256 "fef667143a46c313f6e6eddebf30824548d326c79d6411357f0a3e481210c411"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.38/rkat-rest-0.9.38-aarch64-apple-darwin.tar.gz"
    sha256 "42f5e50df254001ef63b4bb2041e2234b3ff18548ad114a3f7712639a6b3a310"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.38/rkat-mcp-0.9.38-aarch64-apple-darwin.tar.gz"
    sha256 "2776c169e3c010894daa333fb54d19ab9a63ed30516efc54fc77bc717f9b6ac0"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.38/rkat-0.9.38-x86_64-apple-darwin.tar.gz"
    sha256 "2b2146c23016d192d5e727df8accc8963d0e532e4f37adb2e78c3e9db6b7dad9"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.38/rkat-rpc-0.9.38-x86_64-apple-darwin.tar.gz"
    sha256 "81a41ed047820b4ce7dde624bf5915679b92b26ee2bcbb10d02d2c0ca3b7ac49"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.38/rkat-rest-0.9.38-x86_64-apple-darwin.tar.gz"
    sha256 "61a7dde86307c962d2358680c8d6b5440392daea07aecb5eb9a6d054c94c3bbc"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.38/rkat-mcp-0.9.38-x86_64-apple-darwin.tar.gz"
    sha256 "8d5ecaa80fb984af449de8b92ecaa28e2ad3dd39c7131af15d21ba57a451cac2"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.38/rkat-0.9.38-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "c49bca67dc15aee95e3cfa20f5d59df1e3bddd4c59ec2cb0765a67326a6351c5"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.38/rkat-rpc-0.9.38-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "2e35e24c1f50e3a9e6a7dad3b4a1054ee464c76e409c712ceda8f2222ae44b58"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.38/rkat-rest-0.9.38-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "334f36c6c7cba9cdc973c836623c6ddb9527119157a07ab6cd2b32ad82f6e816"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.38/rkat-mcp-0.9.38-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "7ebfae9c2978f436ac9a8b7853886040e4e691cd62370c1f17847e1434f4387f"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.38/rkat-0.9.38-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "5ad6b125daff54829983951c66deac538efbd20d23ebc812a58ae0e5ef9d1daf"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.38/rkat-rpc-0.9.38-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "4c1879d1b12c30e8bb1f03b7c19379e94c5709b53f81bfdb8eb6e3b793fb75a7"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.38/rkat-rest-0.9.38-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ff8abbed41c47bd862d40a3180d01654d423818825d64c15cccc576659b59236"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.38/rkat-mcp-0.9.38-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "091c85fe2d921be2f1b007ffdd32dc9cca646f251a6cd89d113e8953dde6ea75"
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
