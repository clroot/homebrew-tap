class Runnerctl < Formula
  desc "Manage ephemeral GitHub Actions runner pools on one Docker host"
  homepage "https://github.com/clroot/runnerctl"
  url "https://github.com/clroot/runnerctl/archive/refs/tags/v0.4.11.tar.gz"
  sha256 "bca9fbc6c51a39d6262e8af265f0cfa7d4ba1c7ae895b33a23ef782e0efec14c"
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
