class Runnerctl < Formula
  desc "Manage ephemeral GitHub Actions runner pools on one Docker host"
  homepage "https://github.com/clroot/runnerctl"
  url "https://github.com/clroot/runnerctl/archive/refs/tags/v0.4.7.tar.gz"
  sha256 "3f717234fa053a9865eb61ec7df635bde3e90edcbf832249bdbdc33237ec9098"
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
