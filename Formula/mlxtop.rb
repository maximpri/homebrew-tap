class Mlxtop < Formula
  desc "Top-style monitor for local LLM servers: memory, paging and throughput"
  homepage "https://github.com/maximpri/mlxtop"
  url "https://github.com/maximpri/mlxtop/archive/refs/tags/v3.6.2.tar.gz"
  sha256 "b232edcb948ebeb472aac8226220d34d9e5b3dda8dadbd84aa81a0decdf2d945"
  license "MIT"
  head "https://github.com/maximpri/mlxtop.git", branch: "main"

  bottle do
    root_url "https://github.com/maximpri/homebrew-tap/releases/download/mlxtop-3.6.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "77df791c057eccc498dd4d09ba33759c4351ca2c2b04f8ee163062002fb25698"
    sha256 cellar: :any,                 x86_64_linux: "0f55fc601d0b6b1ab942ee7d7e98ebc8cadaa870bd1fb0a37dbeb2e31ee5031b"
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
