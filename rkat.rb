class Rkat < Formula
  desc "Minimal, high-performance agent harness for LLM-powered applications"
  homepage "https://github.com/lukacf/meerkat"
  version "0.9.34"
  license "MIT"

  on_macos do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.34/rkat-0.9.34-aarch64-apple-darwin.tar.gz"
    sha256 "30f62f8a0aa58464085ddc9c02c0cf8588128f5c4e35ee788659e39fbdd6ef07"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.34/rkat-rpc-0.9.34-aarch64-apple-darwin.tar.gz"
    sha256 "1679ea9785124b371677ad72f185405f4f8e5de570021a30c9f7bd06e50ef554"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.34/rkat-rest-0.9.34-aarch64-apple-darwin.tar.gz"
    sha256 "a0e960a0fcb49ef94684a5e277056cafc3cfe583f7d5c34753162f5cfe26a289"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.34/rkat-mcp-0.9.34-aarch64-apple-darwin.tar.gz"
    sha256 "ab37f1b8c794800bbb9ec96efb7d0e89046a593c91498f46a86b7e51b7fdb9d4"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.34/rkat-0.9.34-x86_64-apple-darwin.tar.gz"
    sha256 "5a2a896f3cdbf16ff2dee63fc952262fdcb3c4dc85197157ce0456c22de76f4c"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.34/rkat-rpc-0.9.34-x86_64-apple-darwin.tar.gz"
    sha256 "4a694f86bcd7fed57a2671c8455f8187c578a0155142a76bd20747c8f8230ab2"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.34/rkat-rest-0.9.34-x86_64-apple-darwin.tar.gz"
    sha256 "18ab9de75e40c73683dbe38319d4ea9d3551acd03474ef3dbff1feacef285d59"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.34/rkat-mcp-0.9.34-x86_64-apple-darwin.tar.gz"
    sha256 "4d3264ca40369b2f827cd95db1a6e04e7e3c7e0d158a166563029be6e10b50a9"
  end

    end
  end

  on_linux do
    on_arm do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.34/rkat-0.9.34-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "c034790fb55b8d732b344cbb2c69f6e64907395f9c9974ee268b5de5a118dd0a"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.34/rkat-rpc-0.9.34-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "b3cc984e6474f4272422838bee1c8ee7ac90be40dc7c2af36eed165d3b869f5d"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.34/rkat-rest-0.9.34-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "62799b717e5826d1f9a4dbebe818bf2d46e0dfc7b8523eab5b75170f64618d4f"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.34/rkat-mcp-0.9.34-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "aa9dfa70946c0ab12784e4d057305497f5095d4edfa4be6d15b2a20cf42dc1b0"
  end

    end

    on_intel do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.34/rkat-0.9.34-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ae81f09a9028d484c4e23b84c50633b43e74445e41471268974398de7cc3c69b"

  resource "rkat-rpc" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.34/rkat-rpc-0.9.34-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "cdda76b0e718c18f019a4d563e9eddd4248c453557998b28e9e9ddf8c3150bb4"
  end

  resource "rkat-rest" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.34/rkat-rest-0.9.34-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "1953786306a427a45ee075643e1968301134c6001f5d078379df533b1d491b0f"
  end

  resource "rkat-mcp" do
    url "https://github.com/lukacf/meerkat/releases/download/v0.9.34/rkat-mcp-0.9.34-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "69395498ca182dd108ea9d92d8b2cfb1806ce876c5f1fb355d7697d2bf2861d1"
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
