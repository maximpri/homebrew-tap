class Mlxtop < Formula
  desc "Top-style monitor for local LLM servers: memory, paging and throughput"
  homepage "https://github.com/maximpri/mlxtop"
  url "https://github.com/maximpri/mlxtop/archive/refs/tags/v3.12.1.tar.gz"
  sha256 "9e61a100a816d82d78ffb4d61feda9c8e052eb09fd63d332d4e16c1c357ab1ea"
  license "MIT"
  head "https://github.com/maximpri/mlxtop.git", branch: "main"

  bottle do
    root_url "https://github.com/maximpri/homebrew-tap/releases/download/mlxtop-3.12.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "e65127ed16c0cfb39616d1cce524b94d8642e6de622e99a74118f6404de4df71"
    sha256 cellar: :any,                 x86_64_linux: "8ea1593077209aa7357c46b5a7551cebe9ab64b490d6bb094c1e4dbe51a8e9e3"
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
