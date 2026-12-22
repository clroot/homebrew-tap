class Runnerctl < Formula
  desc "Manage ephemeral GitHub Actions runner pools on one Docker host"
  homepage "https://github.com/clroot/runnerctl"
  url "https://github.com/clroot/runnerctl/archive/refs/tags/v0.4.9.tar.gz"
  sha256 "40ce7845e01cb745191c9287c09e24dbd3f445106f05c25dd1e3021bdfe934a6"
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
