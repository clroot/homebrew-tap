class GitPullAll < Formula
  desc "Pull every git repository below the current directory, in parallel"
  homepage "https://github.com/clroot/git-pull-all"
  url "https://github.com/clroot/git-pull-all/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "dbec740978f14348702d9639986bb936a4ae9ffae5d2b81a8fb22e7f61a9e46e"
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
