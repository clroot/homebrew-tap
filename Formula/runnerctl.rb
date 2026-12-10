class Runnerctl < Formula
  desc "Manage ephemeral GitHub Actions runner pools on one Docker host"
  homepage "https://github.com/clroot/runnerctl"
  url "https://github.com/clroot/runnerctl/archive/refs/tags/v0.4.6.tar.gz"
  sha256 "1edeb9515e9faef2cdc2151df1bd1831d765c2f0ec3ac7f04dbf09948126f1db"
  license "MIT"
  head "https://github.com/clroot/runnerctl.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      Docker must be running to manage runners. Pull the matching runner image:
        runnerctl image pull
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/runnerctl --version")
  end
end
