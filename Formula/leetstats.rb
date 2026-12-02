class Leetstats < Formula
  desc "BBS-style hostname banner and system stats for terminal logins"
  homepage "https://github.com/meiji-industries/leetstats"
  version "1.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/meiji-industries/leetstats/releases/download/v1.4.1/leetstats-macos-aarch64.tar.gz"
      sha256 "5007c35d4bc5db8f8d363cd6dc3a089adae2f2f3684db55fd7695de8077f284f"
    end
    on_intel do
      url "https://github.com/meiji-industries/leetstats/releases/download/v1.4.1/leetstats-macos-x86_64.tar.gz"
      sha256 "3dcc8a65fe0c8922ef74eed35c6ed7e4d005aa0b6eb3e82081f76d1fe678a634"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/meiji-industries/leetstats/releases/download/v1.4.1/leetstats-linux-aarch64.tar.gz"
      sha256 "366a5cad3f8f2cbaff3b13ba537007549cf7d1966fa1d7c97e1938da0a68ac1b"
    end
    on_intel do
      url "https://github.com/meiji-industries/leetstats/releases/download/v1.4.1/leetstats-linux-x86_64.tar.gz"
      sha256 "c44c052b3feaf713f5b9a5e7f1e9baef75b00a2ff6d0ab73a29bc846ceace76e"
    end
  end

  def install
    bin.install "leetstats"
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES"
  end

  test do
    assert_match "leetstats #{version}", shell_output("#{bin}/leetstats --version")
    assert_match "▀▀▀▀▀█░▒ ▄██▀▀██▄", shell_output("#{bin}/leetstats --hostname GO")
    assert_match "BREWTEST", shell_output("#{bin}/leetstats --compact --hostname brewtest")
  end
end
