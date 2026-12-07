class Mlxtop < Formula
  desc "Top-style monitor for local LLM servers: memory, paging and throughput"
  homepage "https://github.com/maximpri/mlxtop"
  url "https://github.com/maximpri/mlxtop/archive/refs/tags/v3.6.3.tar.gz"
  sha256 "fab818bc8cf1dfa03c9041d579b618286c1d3f232e0f049795260337e5b075c0"
  license "MIT"
  head "https://github.com/maximpri/mlxtop.git", branch: "main"

  bottle do
    root_url "https://github.com/maximpri/homebrew-tap/releases/download/mlxtop-3.6.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "c007c3d19c2e5d1fcd78b1df61bb0a4e9178a8e5b15c8ef538fc00667c419dd8"
    sha256 cellar: :any,                 x86_64_linux: "90ab67e04a38d7e1c98f2d955578dcb1ca5de02576f45b0e587cc71244d3df98"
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
