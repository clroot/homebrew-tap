class Runnerctl < Formula
  desc "Manage ephemeral GitHub Actions runner pools on one Docker host"
  homepage "https://github.com/clroot/runnerctl"
  url "https://github.com/clroot/runnerctl/archive/refs/tags/v0.4.10.tar.gz"
  sha256 "26282c6263dfb60d2ebb3f52a025df4b43eaab1e23ad00aec161f7dca1e6f8c6"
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
