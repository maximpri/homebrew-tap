class Mlxtop < Formula
  desc "Top-style monitor for local LLM servers: memory, paging and throughput"
  homepage "https://github.com/maximpri/mlxtop"
  url "https://github.com/maximpri/mlxtop/archive/refs/tags/v3.12.0.tar.gz"
  sha256 "c7f40c9c6b6754a4150428b94b4b1f124502d1ca7584903a4daff6c29ee48b3a"
  license "MIT"
  head "https://github.com/maximpri/mlxtop.git", branch: "main"

  bottle do
    root_url "https://github.com/maximpri/homebrew-tap/releases/download/mlxtop-3.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "e6ba1234d702ab0ce4b9ddee96780340e1298a8f2ac426ed64fce35a4c5e63da"
    sha256 cellar: :any,                 x86_64_linux: "09b338ac520cd5d0fc4bcb04d37ea14d93b182791f20c16b455cc0ec47cba31a"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
    pkgshare.install "scripts/record_usage.py"
  end

  def caveats
    <<~EOS
      Run `mlxtop` in a terminal, or `mlxtop doctor` to check the runtime connection.
      The client usage recorder is installed at:
        #{opt_pkgshare}/record_usage.py
    EOS
  end

  test do
    assert_match "mlxtop #{version}", shell_output("#{bin}/mlxtop --version")
    assert_match "Usage: mlxtop", shell_output("#{bin}/mlxtop --help")
    # A static report samples the host without a terminal UI.
    assert_match "PRESSURE", shell_output("#{bin}/mlxtop --once --interval 1")
  end
end
