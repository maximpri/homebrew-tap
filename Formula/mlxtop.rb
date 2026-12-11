class Mlxtop < Formula
  desc "Top-style monitor for local LLM servers: memory, paging and throughput"
  homepage "https://github.com/maximpri/mlxtop"
  url "https://github.com/maximpri/mlxtop/archive/refs/tags/v3.7.1.tar.gz"
  sha256 "28b6f7f8bd77d5aa1ac55d3030857b5096961fb0dc37a4c384b6288f6755d12e"
  license "MIT"
  head "https://github.com/maximpri/mlxtop.git", branch: "main"

  bottle do
    root_url "https://github.com/maximpri/homebrew-tap/releases/download/mlxtop-3.7.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "2005ba05c78cfed538d1d273e924fe933c287213fbc896de2ae74b9d95b982e3"
    sha256 cellar: :any,                 x86_64_linux: "a40b76395dfdbc77a55a3eca45f44b8d227fd560c29bc12f52cea22371ab2d76"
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
