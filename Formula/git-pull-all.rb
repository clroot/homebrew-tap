class GitPullAll < Formula
  desc "Pull every git repository below the current directory, in parallel"
  homepage "https://github.com/clroot/git-pull-all"
  url "https://github.com/clroot/git-pull-all/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "67b3915c504046bff38cbd262e6ae66b141279d1d72a02f1b41f4d84fa544495"
  license "MIT"
  head "https://github.com/clroot/git-pull-all.git", branch: "main"

  def install
    bin.install "git-pull-all"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-pull-all --version")
    system "git", "init", "repo"
    assert_match "1 skipped", shell_output(bin/"git-pull-all")
  end
end
