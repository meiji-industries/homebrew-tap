class Leetstats < Formula
  desc "BBS-style hostname banner and system stats for terminal logins"
  homepage "https://github.com/meiji-industries/leetstats"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/meiji-industries/leetstats/releases/download/v1.4.0/leetstats-macos-aarch64.tar.gz"
      sha256 "2a743b3f0863ecf079400ec69d4b268ce8c8078bd801621358d5931a69ed98d2"
    end
    on_intel do
      url "https://github.com/meiji-industries/leetstats/releases/download/v1.4.0/leetstats-macos-x86_64.tar.gz"
      sha256 "7962b9537b202b33a1b47a8969aa9501f169e9c526e73152aa8845ab0283b4d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/meiji-industries/leetstats/releases/download/v1.4.0/leetstats-linux-aarch64.tar.gz"
      sha256 "bfbd8e37d7a1e74105bcb543fe932c544117214b3e67febcb052cfc194fff018"
    end
    on_intel do
      url "https://github.com/meiji-industries/leetstats/releases/download/v1.4.0/leetstats-linux-x86_64.tar.gz"
      sha256 "3b7de71440d640e3028fa3ed48d342e5e4f8bafb6a41d254bea47f037342e29b"
    end
  end

  def install
    bin.install "leetstats"
    prefix.install "LICENSE"
  end

  test do
    assert_match "leetstats #{version}", shell_output("#{bin}/leetstats --version")
    assert_match "BREWTEST", shell_output("#{bin}/leetstats --compact --hostname brewtest")
  end
end
