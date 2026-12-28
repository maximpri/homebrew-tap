class Mlxtop < Formula
  desc "Top-style monitor for local LLM servers: memory, paging and throughput"
  homepage "https://github.com/maximpri/mlxtop"
  url "https://github.com/maximpri/mlxtop/archive/refs/tags/v3.11.0.tar.gz"
  sha256 "60269228c14269cd4edecae876e2714223e476ae9650478f0c200259f9c7b0b8"
  license "MIT"
  head "https://github.com/maximpri/mlxtop.git", branch: "main"

  bottle do
    root_url "https://github.com/maximpri/homebrew-tap/releases/download/mlxtop-3.11.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "ab8d882fcdb0d0e00fd1879fda7c0b7dde45a3153a8f7e359e497c1ad7fa4008"
    sha256 cellar: :any,                 x86_64_linux: "3ed328951f3fd8b92d67c675dae1a71dcee8f5ca9ac39060a8cb182a8b1b02f3"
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
