class Mlxtop < Formula
  desc "Top-style monitor for local LLM servers: memory, paging and throughput"
  homepage "https://github.com/maximpri/mlxtop"
  url "https://github.com/maximpri/mlxtop/archive/refs/tags/v3.9.0.tar.gz"
  sha256 "7c0e95fc00d0276f4b1f452ff7503f0f021f969b61831919f2e02d0597fa427f"
  license "MIT"
  head "https://github.com/maximpri/mlxtop.git", branch: "main"

  bottle do
    root_url "https://github.com/maximpri/homebrew-tap/releases/download/mlxtop-3.9.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "ee0402f49bcb05ec746b7c321893b2814751fe04a4ade07dfd19ef8c04f6f58e"
    sha256 cellar: :any,                 x86_64_linux: "05bb8d5ae8df35f5265fb53ea42fd655136e625deeb44518c14cabdf05c6541d"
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
