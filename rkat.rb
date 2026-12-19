class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.28"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.28/rkat-0.9.28-aarch64-apple-darwin.tar.gz"
    sha256 "1c67f3fcf121015e9cc0da64be8bd84216d0e1db2a76edc40540bde581fbba90"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.28/rkat-rpc-0.9.28-aarch64-apple-darwin.tar.gz"
    sha256 "cea14f0c2f8c319dfa8222315b5a2a570a69d67b495d82979a990a0d2784273a"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.28/rkat-rest-0.9.28-aarch64-apple-darwin.tar.gz"
    sha256 "8b0bf4a61cfa257658ebedd93504e254371ae6b0d7c9149f1c69dbd2857d5b63"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.28/rkat-mcp-0.9.28-aarch64-apple-darwin.tar.gz"
    sha256 "566b7de1a7203b7b9355fef250435fb2577b88fcfdc02875d8562682639e14b1"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.28/rkat-0.9.28-x86_64-apple-darwin.tar.gz"
    sha256 "324c934b583b4e199569662d11c805d3f3b832e6c841516a8e4d7e02f3029927"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.28/rkat-rpc-0.9.28-x86_64-apple-darwin.tar.gz"
    sha256 "cfdb2a49489ef57c8eef553187c13243e6ea87004ef2db5878a4569b059132fe"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.28/rkat-rest-0.9.28-x86_64-apple-darwin.tar.gz"
    sha256 "7874f48b3329329e01f35ce1ad52e0814438e6ea9c8cfa8e41ff73c8c9549ceb"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.28/rkat-mcp-0.9.28-x86_64-apple-darwin.tar.gz"
    sha256 "d07ea41ab0f1ce620c618ae74b0ed06ce1bcdb61639fe8e063620ef56485b89a"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.28/rkat-0.9.28-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "3a4f9012295d4ab146a06f7dc43a57cf6627337f8ff2930fd6f61768c7d0c1fc"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.28/rkat-rpc-0.9.28-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "222f5aca2ac3ce1a0c5ce9d46a1ab279cc7d91f366c3f0487a4b435d9c5df3c5"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.28/rkat-rest-0.9.28-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "3220bb47bf61e7cafc60a62a915888c300d58da152b70feb78fc6ea20a054f0a"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.28/rkat-mcp-0.9.28-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "ed89d1781946818f4631efea3ac36e01015bc8c27f7f5a56f6cbe9d38589703c"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.28/rkat-0.9.28-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "8b84ae81b0ed42777be26641e8ad4bf47064111d09c4818f7ecd3f32192fa02b"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.28/rkat-rpc-0.9.28-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ef99be4b1cbcf7e52fe90d7e670be81f1835b983c5368fd74b69fb72abc0b912"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.28/rkat-rest-0.9.28-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "dc9ef17139717ba82833f1d726390b779e9b086904ed3b3101a724eba8c0c20d"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.28/rkat-mcp-0.9.28-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ea77c128798f760e40a6f86b710a62fb0e9f10968b361975a0cd17184392e32c"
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
